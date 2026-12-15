import { NextRequest, NextResponse } from "next/server";
import { revalidateTag } from "next/cache";

import { NO_STORE, requireAdmin } from "@/lib/adminAuth";
import { ARTIFACTS_TAG, COLLECTIONS_TAG } from "@/lib/serverArtifacts";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

/**
 * Publishes admin edits: saves do not revalidate, so a batch of edits costs one
 * site refresh (ISR rewrite) instead of one per save.
 */
export async function POST(request: NextRequest) {
  const denied = requireAdmin(request);
  if (denied) return denied;
  revalidateTag(ARTIFACTS_TAG, { expire: 0 });
  revalidateTag(COLLECTIONS_TAG, { expire: 0 });
  return NextResponse.json({ ok: true }, { headers: NO_STORE });
}
