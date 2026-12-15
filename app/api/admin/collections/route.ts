import { NextRequest, NextResponse } from "next/server";

import { getSupabaseAdmin } from "@/lib/supabaseAdmin";
import { jsonError, NO_STORE, requireAdmin } from "@/lib/adminAuth";
import { collectionSeverity, normalize, type AdminCollection } from "@/lib/adminTypes";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const MAX_SIZE = 200; // the largest table page (PAGE_SIZES in admin/_components/ui)

/**
 * Collections, newest first. Modes:
 *   ?page=0&size=100&q=&severity=  one table page: { rows, total }
 *   (no page)                      every collection's id + name, for the
 *                                  artifact editor's checkboxes: { items }
 */
export async function GET(request: NextRequest) {
  const denied = requireAdmin(request);
  if (denied) return denied;

  const sp = request.nextUrl.searchParams;
  const supabase = getSupabaseAdmin();

  if (!sp.has("page")) {
    const { data, error } = await supabase.from("collections").select("id, name").order("id", { ascending: false });
    if (error) return jsonError(error.message);
    return NextResponse.json({ items: data || [] }, { headers: NO_STORE });
  }

  const page = Math.max(0, Math.floor(Number(sp.get("page")) || 0));
  const size = Math.min(MAX_SIZE, Math.max(1, Math.floor(Number(sp.get("size")) || 100)));
  const severity = sp.get("severity") || "";
  const q = normalize((sp.get("q") || "").trim());

  // A few hundred rows at most (PostgREST max 1000): filtered here, the browser gets one page
  const { data, error } = await supabase
    .from("collections")
    .select("id, updated_at, name, description")
    .order("id", { ascending: false })
    .returns<AdminCollection[]>();
  if (error) return jsonError(error.message);

  const matched = (data || []).filter((c) => {
    if (severity && (collectionSeverity(c) || "none") !== severity) return false;
    return !q || String(c.id) === q || normalize(c.name).includes(q);
  });
  const rows = matched.slice(page * size, page * size + size);
  return NextResponse.json({ rows, total: matched.length }, { headers: NO_STORE });
}

/** Create (no id) or update one collection. */
export async function POST(request: NextRequest) {
  const denied = requireAdmin(request);
  if (denied) return denied;

  let body: Partial<AdminCollection> & { force?: boolean };
  try {
    body = await request.json();
  } catch {
    return jsonError("Invalid request body", 400);
  }

  const id = body.id == null ? null : Number(body.id);
  if (id !== null && !(Number.isInteger(id) && id > 0)) return jsonError("Invalid id", 400);
  const clean = (v: unknown) => (typeof v === "string" && v.trim() ? v.trim() : null);

  const supabase = getSupabaseAdmin();
  const { data, error } = await supabase.rpc("admin_save_collection", {
    p: {
      id,
      name: clean(body.name),
      description: clean(body.description),
      // Optimistic locking: the version the admin loaded, or force to overwrite
      expected_updated_at: clean(body.updated_at),
      force: body.force === true,
    },
  });
  if (error) return jsonError(error.message, error.code === "PT409" ? 409 : 500);
  const savedId = Number(data);

  // No revalidation here: edits are published together (POST /api/admin/revalidate)
  const { data: row } = await supabase.from("collections").select("updated_at").eq("id", savedId).single();
  return NextResponse.json({ id: savedId, updated_at: row?.updated_at ?? null }, { headers: NO_STORE });
}
