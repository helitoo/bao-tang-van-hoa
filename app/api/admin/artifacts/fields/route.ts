import { NextRequest, NextResponse } from "next/server";

import { getSupabaseAdmin } from "@/lib/supabaseAdmin";
import { jsonError, NO_STORE, requireAdmin } from "@/lib/adminAuth";
import { ARTIFACT_STATUSES } from "@/lib/adminTypes";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const HEX = /^#[0-9A-F]{6}$/i;

/**
 * Batch tools and the table's status dropdown: update only colors /
 * coordinates / status of one artifact, leaving every other field and its
 * relations untouched. Does not revalidate: the publish workflow refreshes the
 * site and the API cache once for the whole batch.
 * Optimistic locking: with `updated_at` (the version the batch saw), the row
 * is written only if nobody changed it since; otherwise 409 and nothing saved.
 */
export async function PATCH(request: NextRequest) {
  const denied = requireAdmin(request);
  if (denied) return denied;

  let body: Record<string, unknown>;
  try {
    body = await request.json();
  } catch {
    return jsonError("Invalid request body", 400);
  }

  const id = Number(body.id);
  if (!(Number.isInteger(id) && id > 0)) return jsonError("Invalid id", 400);

  const update: Record<string, unknown> = {};

  if ("colors" in body) {
    const colors = Array.isArray(body.colors) ? body.colors.map(String) : [];
    if (colors.length === 0 || !colors.every((c) => HEX.test(c))) {
      return jsonError("Colors must be a list of #RRGGBB", 400);
    }
    update.colors = colors.map((c) => c.toUpperCase());
  }

  if ("coordinates" in body) {
    const c = Array.isArray(body.coordinates) ? body.coordinates.map(Number) : [];
    if (c.length !== 2 || c.some((n) => !Number.isFinite(n))) {
      return jsonError("Coordinates must be two numbers: lat, lng", 400);
    }
    update.coordinates = c;
  }

  if ("status" in body) {
    if (!ARTIFACT_STATUSES.includes(body.status as never)) {
      return jsonError(`Status must be one of ${ARTIFACT_STATUSES.join(", ")}`, 400);
    }
    update.status = body.status;
  }

  if (Object.keys(update).length === 0) return jsonError("Nothing to update", 400);

  const supabase = getSupabaseAdmin();
  let q = supabase.from("artifacts").update(update).eq("id", id);
  if (typeof body.updated_at === "string" && body.updated_at) q = q.eq("updated_at", body.updated_at);
  const { data, error } = await q.select("id, updated_at");
  if (error) return jsonError(error.message);

  if (!data || data.length === 0) {
    const { data: exists } = await supabase.from("artifacts").select("id").eq("id", id).maybeSingle();
    return exists
      ? jsonError(`Artifact ${id} was changed by someone else; reload the page to include it`, 409)
      : jsonError(`Artifact ${id} not found`, 404);
  }

  return NextResponse.json({ id, updated_at: data[0].updated_at }, { headers: NO_STORE });
}
