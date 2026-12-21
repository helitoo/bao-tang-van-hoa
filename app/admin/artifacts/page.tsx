"use client";

import { useCallback, useEffect, useMemo, useState } from "react";
import { createPortal } from "react-dom";
import { toast } from "react-toastify";

import { CATEGORY_GROUPS, eraDate } from "@/lib/consts/categories";
import {
  ARTIFACT_STATUSES,
  fieldSeverity,
  toIndexRow,
  type AdminArtifact,
  type AdminArtifactIndexRow,
  type ArtifactStatus,
} from "@/lib/adminTypes";

import { confirmOverwrite, isConflict, useAdminFetch } from "../_components/AdminGate";
import { useEditor } from "../_components/useEditor";
import BatchTools from "../_components/BatchTools";
import {
  canGeocode,
  generateColors,
  generateGps,
} from "../_components/tools";
import {
  AdminTable,
  EditDialog,
  Field,
  normalize,
  Pager,
  Thumb,
  Toolbar,
  useServerPaging,
  type Column,
} from "../_components/ui";

/** The collections list only needs id + name (sidebar checkboxes). */
type CollectionOption = { id: number; name: string | null };

// Form state: arrays / coordinates edited as plain text
type Form = {
  id: number | null;
  created_at?: string;
  updated_at?: string | null; // version loaded, sent back for the conflict check
  name: string;
  short_description: string;
  description: string;
  main_image_url: string;
  supporting_image_urls: string; // one per line
  original_author: string;
  photographer: string;
  archive: string;
  contributor: string;
  original_date: string;
  publish_date: string;
  location: string;
  coordinates: string; // "lat, lng"
  colors: string; // space separated
  status: ArtifactStatus;
  category_ids: number[];
  collection_ids: number[];
};

const EMPTY: Form = {
  id: null,
  name: "",
  short_description: "",
  description: "",
  main_image_url: "",
  supporting_image_urls: "",
  original_author: "",
  photographer: "",
  archive: "",
  contributor: "",
  original_date: "",
  publish_date: "",
  location: "",
  coordinates: "",
  colors: "",
  status: "PENDING",
  category_ids: [],
  collection_ids: [],
};

function toForm(a: AdminArtifact): Form {
  return {
    id: a.id,
    created_at: a.created_at,
    updated_at: a.updated_at ?? null,
    name: a.name || "",
    short_description: a.short_description || "",
    description: a.description || "",
    main_image_url: a.main_image_url || "",
    supporting_image_urls: (a.supporting_image_urls || []).join("\n"),
    original_author: a.original_author || "",
    photographer: a.photographer || "",
    archive: a.archive || "",
    contributor: a.contributor || "",
    original_date: a.original_date || "",
    publish_date: a.publish_date || "",
    location: a.location || "",
    coordinates: (a.coordinates || []).join(", "),
    colors: (a.colors || []).join(" "),
    status: a.status,
    category_ids: [...a.category_ids].sort((x, y) => x - y),
    collection_ids: [...a.collection_ids].sort((x, y) => x - y),
  };
}

const str = (s: string) => s.trim() || null;
const list = (s: string, sep: RegExp) => {
  const items = s.split(sep).map((x) => x.trim()).filter(Boolean);
  return items.length ? items : null;
};

/** Throws a readable message when the form can't be saved. */
function fromForm(f: Form): AdminArtifact {
  let coordinates: number[] | null = null;
  if (f.coordinates.trim()) {
    coordinates = f.coordinates.split(/[,;\s]+/).filter(Boolean).map(Number);
    if (coordinates.length !== 2 || coordinates.some((n) => !Number.isFinite(n))) {
      throw new Error('Coordinates must be "lat, lng", e.g. 10.7629, 106.738');
    }
  }
  return {
    id: f.id,
    created_at: f.created_at,
    updated_at: f.updated_at ?? null,
    name: str(f.name),
    short_description: str(f.short_description),
    description: str(f.description),
    main_image_url: str(f.main_image_url),
    supporting_image_urls: list(f.supporting_image_urls, /\n/),
    original_author: str(f.original_author),
    photographer: str(f.photographer),
    archive: str(f.archive),
    contributor: str(f.contributor),
    original_date: str(f.original_date),
    publish_date: str(f.publish_date),
    location: str(f.location),
    coordinates,
    colors: list(f.colors, /\s+/),
    status: f.status,
    category_ids: f.category_ids,
    collection_ids: f.collection_ids,
  };
}

/** What the coordinates were geocoded from: the location of an architecture artifact. */
const geoSource = (f: Form) => (canGeocode(f.category_ids, f.location) ? f.location.trim() : null);

/**
 * Data derived from other fields goes stale when its source is edited:
 *   - colors come from the main image: changing the image clears them,
 *   - coordinates of an architecture artifact come from its location:
 *     changing the location or removing the architecture category clears them,
 *   - the original date is filled from the era categories (eraDate).
 * Values regenerated after the edit are kept, and putting the source back
 * restores the original values.
 */
function invalidateDerived(original: Form, draft: Form, patch: Partial<Form>) {
  const next = { ...draft, ...patch };
  const out: Partial<Form> = { ...patch };
  const cleared: string[] = [];

  if ("main_image_url" in patch) {
    const changed = next.main_image_url.trim() !== original.main_image_url.trim();
    if (changed && original.colors && draft.colors === original.colors) {
      out.colors = "";
      cleared.push("colors");
    } else if (!changed && !draft.colors) out.colors = original.colors;
  }

  const origGeo = geoSource(original);
  if (origGeo !== null && ("location" in patch || "category_ids" in patch)) {
    const changed = geoSource(next) !== origGeo;
    if (changed && original.coordinates && draft.coordinates === original.coordinates) {
      out.coordinates = "";
      cleared.push("coordinates");
    } else if (!changed && !draft.coordinates) out.coordinates = original.coordinates;
  }

  // The original date follows the era categories while it is empty or still the
  // auto value; a typed date is never overwritten.
  if ("category_ids" in patch && !("original_date" in patch)) {
    const current = draft.original_date.trim();
    if (!current || current === eraDate(draft.category_ids)) out.original_date = eraDate(next.category_ids);
  }

  return { patch: out, cleared };
}

// ------------------------------------------------------------- stall
/**
 * Stall: one template of artifact fields, kept in this browser (localStorage).
 * In stall mode a click on a table row applies it to that artifact and saves.
 *   flexibly: only filled fields are applied; categories / collections are added
 *   strictly: every field is applied, empty ones clear; categories / collections replace
 */
type StallMode = "flexibly" | "strictly";
const STALL_TEXT = [
  "name",
  "short_description",
  "description",
  "main_image_url",
  "supporting_image_urls",
  "original_author",
  "photographer",
  "archive",
  "contributor",
  "original_date",
  "publish_date",
  "location",
  "coordinates",
  "colors",
] as const;
type StallFields = Pick<Form, (typeof STALL_TEXT)[number] | "category_ids" | "collection_ids"> & {
  status: ArtifactStatus | ""; // "" keeps the artifact's status
};
type Stall = StallFields & { mode: StallMode };
const STALL_KEY = "admin-stall";

function toStall(f: StallFields, mode: StallMode): Stall {
  const text = Object.fromEntries(STALL_TEXT.map((k) => [k, f[k]])) as Pick<Form, (typeof STALL_TEXT)[number]>;
  return { ...text, status: f.status, category_ids: f.category_ids, collection_ids: f.collection_ids, mode };
}
const EMPTY_STALL: Stall = { ...toStall(EMPTY, "flexibly"), status: "" };

function readStall(): Stall | null {
  try {
    const raw = localStorage.getItem(STALL_KEY);
    return raw ? { ...EMPTY_STALL, ...JSON.parse(raw) } : null;
  } catch {
    return null;
  }
}
function writeStall(stall: Stall | null) {
  try {
    if (stall) localStorage.setItem(STALL_KEY, JSON.stringify(stall));
    else localStorage.removeItem(STALL_KEY);
  } catch {}
}

/** The form after applying the stall, plus derived fields it made stale (see invalidateDerived). */
function applyStallTo(stall: Stall, form: Form) {
  const strict = stall.mode === "strictly";
  const union = (a: number[], b: number[]) => Array.from(new Set([...a, ...b])).sort((x, y) => x - y);
  const patch: Partial<Form> = {
    category_ids: strict ? stall.category_ids : union(form.category_ids, stall.category_ids),
    collection_ids: strict ? stall.collection_ids : union(form.collection_ids, stall.collection_ids),
  };
  for (const k of STALL_TEXT) if (strict || stall[k].trim()) patch[k] = stall[k];
  if (stall.status) patch.status = stall.status;

  const { patch: full, cleared } = invalidateDerived(form, form, patch);
  // Colors / coordinates given by the stall itself are fresh: keep them
  for (const k of ["colors", "coordinates"] as const) if (patch[k]) full[k] = patch[k];
  return { form: { ...form, ...full }, cleared: cleared.filter((k) => !patch[k as "colors"]) };
}

const STATUS_BADGE: Record<ArtifactStatus, string> = {
  ACTIVE: "bg-green-100 text-green-800",
  PENDING: "bg-amber-100 text-amber-800",
  HIDDEN: "bg-slate-200 text-slate-700",
};

export default function ArtifactsAdminPage() {
  const fetchJson = useAdminFetch();
  const [opening, setOpening] = useState<number | null>(null);
  const [collections, setCollections] = useState<CollectionOption[]>([]);
  const [query, setQuery] = useState("");
  const [severity, setSeverity] = useState("");
  const [status, setStatus] = useState("");
  // One page of light rows, paged by the server; a full artifact is loaded when opened
  const { rows, setRows, loading, unfiltered, reload, resetPage, pager } = useServerPaging<AdminArtifactIndexRow>(
    fetchJson,
    "/api/admin/artifacts",
    { q: query, status, severity },
  );
  // Count of every artifact, known whenever no filter is set
  const [allTotal, setAllTotal] = useState(0);
  if (unfiltered && !loading && pager.total !== allTotal) setAllTotal(pager.total);
  const [busy, setBusy] = useState(false);
  const [statusBusy, setStatusBusy] = useState<number | null>(null);
  const editor = useEditor<Form>("artifact");
  const editingKey = editor.editing?.key;
  const d = editor.draft;

  const [stall, setStall] = useState<Stall | null>(null);
  const [stallMode, setStallMode] = useState(false);
  const stallEditor = useEditor<Stall>("stall");
  const [navSlot, setNavSlot] = useState<HTMLElement | null>(null);
  useEffect(() => {
    setStall(readStall());
    setNavSlot(document.getElementById("admin-nav-slot"));
  }, []);

  /** Opens the stall dialog on the current stall; `prefill` (Add to stall) shows as unsaved changes. */
  function openStall(prefill?: Stall) {
    stallEditor.open("stall", stall ?? EMPTY_STALL);
    if (prefill) stallEditor.update(prefill);
  }

  function saveStall(next: Stall | null) {
    writeStall(next);
    setStall(next);
    if (!next) setStallMode(false);
    stallEditor.finish();
    toast.success(next ? "Stall saved" : "Stall cleared");
  }

  /** Stall mode click: load the artifact fresh, apply the stall, save it. */
  async function applyStall(id: number) {
    if (!stall || opening !== null) return;
    if (id === d?.id) {
      toast.info("This artifact is open in the detail panel: close it first");
      return;
    }
    setOpening(id);
    try {
      const full = await loadFull(id);
      if (!full) throw new Error(`Artifact #${id} no longer exists`);
      const { form, cleared } = applyStallTo(stall, toForm(full));
      const payload = fromForm(form);
      const saved = await fetchJson<{ id: number; updated_at: string | null }>("/api/admin/artifacts", {
        method: "POST",
        body: JSON.stringify(payload),
      });
      putRow(toIndexRow({ ...payload, ...saved }));
      toast.success(
        `Stall applied to #${id}` + (cleared.length ? `; cleared ${cleared.join(" and ")}, regenerate if needed` : ""),
      );
    } catch (err) {
      toast.error(isConflict(err) ? `Artifact #${id} was changed meanwhile: click it again` : (err as Error).message);
    } finally {
      setOpening(null);
    }
  }

  useEffect(() => {
    fetchJson<{ items: CollectionOption[] }>("/api/admin/collections")
      .then((c) => setCollections(c.items))
      .catch((err) => toast.error((err as Error).message));
  }, [fetchJson]);

  const columns: Column<AdminArtifactIndexRow>[] = [
    { header: "ID", className: "w-14 tabular-nums text-slate-500", cell: (a) => a.id },
    { header: "Image", className: "w-12", cell: (a) => <Thumb url={a.main_image_url} /> },
    {
      header: "Name",
      cell: (a) => a.name || <span className="italic text-red-600">(no name)</span>,
    },
    {
      header: "Status",
      className: "w-20",
      cell: (a) => (
        <select
          value={a.status}
          disabled={a.id === d?.id || statusBusy === a.id}
          title={a.id === d?.id ? "Change it in the detail panel" : "Saved right away"}
          onClick={(e) => e.stopPropagation()}
          onChange={(e) => quickStatus(a, e.target.value as ArtifactStatus)}
          className={`cursor-pointer rounded px-1 py-0.5 text-[10px] font-medium outline-none disabled:cursor-default disabled:opacity-60 ${STATUS_BADGE[a.status]}`}
        >
          {ARTIFACT_STATUSES.map((s) => (
            <option key={s}>{s}</option>
          ))}
        </select>
      ),
    },
  ];

  /** Status from the table dropdown: saved at once, public after the next publish workflow. */
  async function quickStatus(row: AdminArtifactIndexRow, status: ArtifactStatus) {
    setStatusBusy(row.id);
    try {
      await fetchJson("/api/admin/artifacts/fields", {
        method: "PATCH",
        body: JSON.stringify({ id: row.id, status }),
      });
      putRow({ ...row, status });
      toast.success(`Artifact #${row.id}: ${status}`);
    } catch (err) {
      toast.error((err as Error).message);
    } finally {
      setStatusBusy(null);
    }
  }

  /** Updates a row shown on this page (other pages are fetched fresh anyway). */
  const putRow = useCallback((row: AdminArtifactIndexRow) => {
    setRows((prev) => prev.map((a) => (a.id === row.id ? row : a)));
  }, [setRows]);

  /** One full artifact, fresh from the database (also refreshes its table row). */
  const loadFull = useCallback(
    async (id: number) => {
      const { items: rows } = await fetchJson<{ items: AdminArtifact[] }>(`/api/admin/artifacts?ids=${id}`);
      const full = rows[0];
      if (full) putRow(toIndexRow({ ...full, id }));
      return full;
    },
    [fetchJson, putRow],
  );

  /** Reloads one artifact from the database into the table. */
  const refreshRow = useCallback(
    async (id: number) => {
      try {
        await loadFull(id);
      } catch {
        // the table just stays as it was
      }
    },
    [loadFull],
  );

  async function openRow(id: number) {
    if (opening !== null) return;
    // The table stays clickable beside the panel: do not drop edits silently
    if (editor.dirty && !window.confirm("Discard unsaved changes?")) return;
    setOpening(id);
    try {
      const full = await loadFull(id);
      if (full) editor.open(String(id), toForm(full));
      else toast.error(`Artifact #${id} no longer exists`);
    } catch (err) {
      toast.error((err as Error).message);
    } finally {
      setOpening(null);
    }
  }

  async function submit(force = false) {
    if (!editor.draft) return;
    let payload: AdminArtifact;
    try {
      payload = fromForm(editor.draft);
    } catch (err) {
      toast.error((err as Error).message);
      return;
    }
    setBusy(true);
    try {
      const { id, updated_at } = await fetchJson<{ id: number; updated_at: string | null }>(
        "/api/admin/artifacts",
        { method: "POST", body: JSON.stringify({ ...payload, force }) },
      );
      if (payload.id === null) reload(); // the new artifact goes to the top of page 1
      else putRow(toIndexRow({ ...payload, id, updated_at }));
      editor.finish();
      toast.success(payload.id === null ? `Created artifact #${id}` : `Saved artifact #${id}`);
    } catch (err) {
      if (isConflict(err) && payload.id !== null) {
        // Someone else saved this artifact since it was opened
        refreshRow(payload.id);
        setBusy(false);
        if (confirmOverwrite(`Artifact #${payload.id}`)) await submit(true);
        return;
      }
      toast.error((err as Error).message);
    } finally {
      setBusy(false);
    }
  }

  const original = editor.editing?.original;
  const set = (patch: Partial<Form>) => {
    if (d && original) {
      const { patch: full, cleared } = invalidateDerived(original, d, patch);
      if (cleared.length) toast.info(`Cleared ${cleared.join(" and ")}: regenerate if needed`);
      editor.update(full);
    } else editor.update(patch);
  };

  return (
    <div className="flex flex-col gap-3 lg:flex-row lg:items-start">
      <div className="min-w-0 lg:w-[45%] lg:shrink-0">
      <Toolbar
        query={query}
        onQuery={(v) => {
          setQuery(v);
          resetPage();
        }}
        severity={severity}
        onSeverity={(v) => {
          setSeverity(v);
          resetPage();
        }}
        count={pager.total}
        total={allTotal}
        onCreate={() => editor.open("new", EMPTY)}
      >
        <select
          className="rounded border border-slate-300 bg-white px-1.5 py-1"
          value={status}
          onChange={(e) => {
            setStatus(e.target.value);
            resetPage();
          }}
        >
          <option value="">Any status</option>
          {ARTIFACT_STATUSES.map((s) => (
            <option key={s}>{s}</option>
          ))}
        </select>
      </Toolbar>

      {stallMode && stall && (
        <div className="mb-2 rounded border border-amber-300 bg-amber-50 px-2 py-1 text-xs text-amber-900">
          Stall mode ({stall.mode === "strictly" ? "Strictly" : "Flexibly"}): click a row to apply the stall and
          save. Click Stall to stop.
        </div>
      )}
      <Pager {...pager} />
      <AdminTable
        key={`${pager.page}-${pager.size}`}
        rows={rows}
        columns={columns}
        rowKey={(a) => a.id ?? "new"}
        severity={(a) => a.severity}
        onRowClick={(a) => (stallMode ? applyStall(a.id) : openRow(a.id))}
        selected={(a) => a.id === d?.id}
        loading={loading || opening !== null}
      />
      <Pager {...pager} />
      </div>

      <div className="min-w-0 lg:flex-1">
      {/* Hidden (not unmounted) while editing, so a running batch keeps going */}
      <div className={d ? "hidden" : ""}>
        <p className="mb-3 hidden rounded border border-dashed border-slate-300 p-6 text-center text-slate-500 lg:block">
          Select an artifact to see its details
        </p>
        <div className="lg:max-w-sm">
          <BatchTools onSaved={putRow} onDone={reload} />
        </div>
      </div>

      {d && (
        <EditDialog
          inline
          title={d.id === null ? "New artifact" : `Artifact #${d.id}`}
          dirty={editor.dirty}
          busy={busy}
          onClose={editor.close}
          onSubmit={() => submit()}
          actions={
            <button
              type="button"
              onClick={() => openStall(toStall(d, stall?.mode ?? "flexibly"))}
              className="rounded border border-slate-300 bg-white px-2 py-0.5 text-xs text-slate-700 hover:bg-slate-100"
            >
              Add to stall
            </button>
          }
          sidebar={
            <RelationSidebar
              categoryIds={d.category_ids}
              collectionIds={d.collection_ids}
              collections={collections}
              onCategories={(category_ids) => set({ category_ids })}
              onCollections={(collection_ids) => set({ collection_ids })}
            />
          }
        >
          <ArtifactFields key={editingKey} d={d} set={(p) => set(p as Partial<Form>)}>
            <div className="text-[11px] text-slate-500">
              {d.created_at ? `Created ${new Date(d.created_at).toLocaleString("en-GB")}` : "Not created yet"}
            </div>
          </ArtifactFields>
        </EditDialog>
      )}
      </div>

      {navSlot &&
        createPortal(
          <>
            <button
              onClick={() => openStall()}
              className="rounded px-2.5 py-1 text-slate-600 hover:bg-slate-100"
            >
              New stall
            </button>
            {stall && (
              <button
                onClick={() => setStallMode((on) => !on)}
                aria-pressed={stallMode}
                title={stallMode ? "Stall mode on: click a row to apply. Click to stop." : "Apply the stall by clicking rows"}
                className={`rounded px-2.5 py-1 ${
                  stallMode ? "bg-amber-500 text-white" : "text-slate-600 hover:bg-slate-100"
                }`}
              >
                Stall
              </button>
            )}
          </>,
          navSlot,
        )}

      {stallEditor.draft && (
        <StallDialog
          draft={stallEditor.draft}
          dirty={stallEditor.dirty}
          collections={collections}
          onChange={stallEditor.update}
          onClose={stallEditor.close}
          onSave={() => saveStall(stallEditor.draft)}
          onClear={() => window.confirm("Clear the stall?") && saveStall(null)}
        />
      )}
    </div>
  );
}

// -------------------------------------------------------------- stall dialog
function StallDialog({
  draft,
  dirty,
  collections,
  onChange,
  onClose,
  onSave,
  onClear,
}: {
  draft: Stall;
  dirty: boolean;
  collections: CollectionOption[];
  onChange: (patch: Partial<Stall>) => void;
  onClose: () => void;
  onSave: () => void;
  onClear: () => void;
}) {
  return (
    <EditDialog
      title="Stall"
      dirty={dirty}
      busy={false}
      onClose={onClose}
      onSubmit={onSave}
      sidebar={
        <RelationSidebar
          categoryIds={draft.category_ids}
          collectionIds={draft.collection_ids}
          collections={collections}
          onCategories={(category_ids) => onChange({ category_ids })}
          onCollections={(collection_ids) => onChange({ collection_ids })}
        />
      }
    >
      <ArtifactFields d={draft} set={onChange} keepStatus>
        <div className="flex items-end gap-2">
          <Field label="Apply mode">
            {(c) => (
              <select
                className={c}
                value={draft.mode}
                onChange={(e) => onChange({ mode: e.target.value as StallMode })}
              >
                <option value="flexibly">Flexibly: only filled fields; add categories / collections</option>
                <option value="strictly">Strictly: every field, empty ones clear; replace categories / collections</option>
              </select>
            )}
          </Field>
          <button
            type="button"
            onClick={onClear}
            className="rounded border border-red-300 bg-white px-2 py-1 text-red-700 hover:bg-red-50"
          >
            Clear stall
          </button>
        </div>
      </ArtifactFields>
    </EditDialog>
  );
}

// ------------------------------------------------------- form fields
/** The artifact fields, shared by the detail panel and the stall dialog. */
function ArtifactFields({
  d,
  set,
  keepStatus,
  children,
}: {
  d: StallFields;
  set: (patch: Partial<StallFields>) => void;
  /** Offer "(keep)" as status: the stall leaves the artifact's status alone */
  keepStatus?: boolean;
  children?: React.ReactNode;
}) {
  const fetchJson = useAdminFetch();
  // Dialog tools: they only fill the form, Submit saves
  const [tool, setTool] = useState<"colors" | "gps" | null>(null);
  const [gpsPlace, setGpsPlace] = useState("");

  async function runTool(id: "colors" | "gps", fn: () => Promise<void>) {
    setTool(id);
    try {
      await fn();
    } catch (err) {
      toast.error((err as Error).message);
    } finally {
      setTool(null);
    }
  }

  return (
    <div className="grid gap-3">
      <Field label="Name" severity={fieldSeverity("name", d.name)}>
        {(c) => <input className={c} value={d.name} onChange={(e) => set({ name: e.target.value })} />}
      </Field>

      <Field label="Status">
        {(c) => (
          <select
            className={c}
            value={d.status}
            onChange={(e) => set({ status: e.target.value as ArtifactStatus | "" })}
          >
            {keepStatus && <option value="">(keep)</option>}
            {ARTIFACT_STATUSES.map((s) => (
              <option key={s}>{s}</option>
            ))}
          </select>
        )}
      </Field>
      {children}

      <Field label="Main image URL" severity={fieldSeverity("main_image_url", d.main_image_url)}>
        {(c) => (
          <div className="flex items-start gap-2">
            <input
              className={c}
              value={d.main_image_url}
              onChange={(e) => set({ main_image_url: e.target.value })}
            />
            <Thumb url={d.main_image_url} size={56} />
          </div>
        )}
      </Field>

      <Field label="Short description" severity={fieldSeverity("short_description", d.short_description)}>
        {(c) => (
          <textarea
            rows={2}
            className={c}
            value={d.short_description}
            onChange={(e) => set({ short_description: e.target.value })}
          />
        )}
      </Field>

      <Field label="Description" severity={fieldSeverity("description", d.description)}>
        {(c) => (
          <textarea
            rows={7}
            className={c}
            value={d.description}
            onChange={(e) => set({ description: e.target.value })}
          />
        )}
      </Field>

      <Field
        label="Supporting images / sources"
        hint="one URL per line"
        severity={fieldSeverity("supporting_image_urls", d.supporting_image_urls)}
      >
        {(c) => (
          <textarea
            rows={3}
            className={`${c} font-mono`}
            value={d.supporting_image_urls}
            onChange={(e) => set({ supporting_image_urls: e.target.value })}
          />
        )}
      </Field>

      {(
        [
          ["original_author", "Original author"],
          ["photographer", "Photographer"],
          ["archive", "Archive"],
          ["contributor", "Contributor"],
          ["original_date", "Original date"],
          ["publish_date", "Publish date"],
          ["location", "Location"],
        ] as const
      ).map(([key, label]) => (
        <Field key={key} label={label} severity={fieldSeverity(key, d[key])}>
          {(c) => <input className={c} value={d[key]} onChange={(e) => set({ [key]: e.target.value })} />}
        </Field>
      ))}

      <Field label="Coordinates" hint="lat, lng" severity={fieldSeverity("coordinates", d.coordinates)}>
        {(c) => (
          <>
            <div className="flex items-center gap-1">
              <input
                className={c}
                placeholder="10.7629, 106.738"
                value={d.coordinates}
                onChange={(e) => set({ coordinates: e.target.value })}
              />
              <ToolButton
                label="Generate GPS"
                busy={tool === "gps"}
                disabled={!!tool || !canGeocode(d.category_ids, d.location)}
                title={
                  canGeocode(d.category_ids, d.location)
                    ? "Look up coordinates from name + location (OpenStreetMap)"
                    : "Only for Architecture artifacts with a location"
                }
                onClick={() =>
                  runTool("gps", async () => {
                    const r = await generateGps(fetchJson, d.name, d.location);
                    if (!r) throw new Error("No place found in Vietnam for this name / location");
                    set({ coordinates: r.coordinates.join(", ") });
                    setGpsPlace(r.place);
                  })
                }
              />
            </div>
            {gpsPlace && <div className="mt-0.5 text-[11px] text-slate-500">Matched: {gpsPlace}</div>}
          </>
        )}
      </Field>

      <Field label="Colors" hint="space separated, e.g. #B91C1C #FACC15" severity={fieldSeverity("colors", d.colors)}>
        {(c) => (
          <div className="flex items-center gap-1">
            <input className={c} value={d.colors} onChange={(e) => set({ colors: e.target.value })} />
            {(list(d.colors, /\s+/) || []).map((col, i) => (
              <span key={i} className="h-5 w-5 shrink-0 rounded border border-slate-300" style={{ background: col }} />
            ))}
            <ToolButton
              label="Generate colors"
              busy={tool === "colors"}
              disabled={!!tool || !d.main_image_url.trim()}
              title="5 dominant colours of the main image"
              onClick={() =>
                runTool("colors", async () => {
                  set({ colors: (await generateColors(fetchJson, d.main_image_url)).join(" ") });
                })
              }
            />
          </div>
        )}
      </Field>

    </div>
  );
}

// ------------------------------------------------------------ sidebar
function RelationSidebar({
  categoryIds,
  collectionIds,
  collections,
  onCategories,
  onCollections,
}: {
  categoryIds: number[];
  collectionIds: number[];
  collections: CollectionOption[];
  onCategories: (ids: number[]) => void;
  onCollections: (ids: number[]) => void;
}) {
  const [q, setQ] = useState("");
  const toggle = (ids: number[], id: number) =>
    (ids.includes(id) ? ids.filter((x) => x !== id) : [...ids, id]).sort((x, y) => x - y);

  const shownCollections = useMemo(() => {
    const nq = normalize(q.trim());
    return collections
      .filter((c) => c.id !== null && (!nq || normalize(c.name).includes(nq) || String(c.id) === nq))
      .sort((a, b) => Number(collectionIds.includes(b.id!)) - Number(collectionIds.includes(a.id!)));
  }, [collections, collectionIds, q]);

  return (
    <div className="space-y-4 text-xs">
      <section>
        <h3 className={`mb-1.5 font-semibold ${categoryIds.length === 0 ? "text-red-600" : ""}`}>
          Categories ({categoryIds.length})
        </h3>
        {CATEGORY_GROUPS.map((g) => (
          <div key={g.id} className="mb-2">
            <div className="mb-1 text-[10px] uppercase tracking-wide text-slate-500">{g.title.en}</div>
            <div className="flex flex-wrap gap-1">
              {g.options.map((cat) => {
                const on = categoryIds.includes(cat.id);
                return (
                  <button
                    key={cat.id}
                    type="button"
                    title={cat.name.vi}
                    onClick={() => onCategories(toggle(categoryIds, cat.id))}
                    className={`rounded-full border px-2 py-0.5 ${
                      on ? "border-slate-800 bg-slate-800 text-white" : "border-slate-300 bg-white hover:bg-slate-100"
                    }`}
                  >
                    {cat.name.en}
                  </button>
                );
              })}
            </div>
          </div>
        ))}
      </section>

      <section>
        <h3 className="mb-1.5 font-semibold">Collections ({collectionIds.length})</h3>
        <input
          className="mb-1.5 w-full rounded border border-slate-300 bg-white px-2 py-1 outline-none"
          placeholder="Filter collections…"
          value={q}
          onChange={(e) => setQ(e.target.value)}
        />
        <div className="space-y-0.5">
          {shownCollections.map((c) => (
            <label key={c.id} className="flex cursor-pointer items-start gap-1.5 rounded px-1 py-0.5 hover:bg-slate-100">
              <input
                type="checkbox"
                className="mt-0.5"
                checked={collectionIds.includes(c.id!)}
                onChange={() => onCollections(toggle(collectionIds, c.id!))}
              />
              <span>
                <span className="text-slate-400">#{c.id}</span> {c.name || "(no name)"}
              </span>
            </label>
          ))}
        </div>
      </section>
    </div>
  );
}

// ------------------------------------------------------- dialog tools
function ToolButton({
  label,
  busy,
  disabled,
  title,
  onClick,
}: {
  label: string;
  busy: boolean;
  disabled: boolean;
  title: string;
  onClick: () => void;
}) {
  return (
    <button
      type="button"
      title={title}
      disabled={disabled}
      onClick={(e) => {
        e.preventDefault(); // it sits inside a <label>
        onClick();
      }}
      className="shrink-0 whitespace-nowrap rounded border border-slate-300 bg-white px-2 py-1 text-[11px] hover:bg-slate-100 disabled:opacity-40"
    >
      {busy ? "Working…" : label}
    </button>
  );
}
