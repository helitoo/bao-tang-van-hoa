import { NextRequest, NextResponse } from "next/server";
import { revalidateTag } from "next/cache";

import { NO_STORE, jsonError, safeEqual } from "@/lib/adminAuth";
import { ARTIFACTS_TAG, COLLECTIONS_TAG } from "@/lib/serverArtifacts";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

/**
 * Refreshes the Data Cache behind /api/mcp, /api/artifacts and /api/export.
 * Called only by the "Publish site (Cloudflare Pages)" workflow, after the
 * static site is deployed, so every `url` the MCP server returns already has
 * its page. Auth: "Authorization: Bearer <REVALIDATE_SECRET>".
 */
export async function POST(request: NextRequest) {
  const secret = process.env.REVALIDATE_SECRET;
  if (!secret || secret.length < 16) {
    return jsonError("REVALIDATE_SECRET is missing or shorter than 16 characters", 500);
  }
  const header = request.headers.get("authorization") || "";
  if (!safeEqual(header, `Bearer ${secret}`)) {
    return NextResponse.json({ error: "Unauthorized" }, { status: 401, headers: NO_STORE });
  }
  revalidateTag(ARTIFACTS_TAG, { expire: 0 });
  revalidateTag(COLLECTIONS_TAG, { expire: 0 });
  return NextResponse.json({ ok: true }, { headers: NO_STORE });
}
