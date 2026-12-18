import { NextResponse } from "next/server";
import { getDataVersionServer } from "@/lib/serverArtifacts";

// Tiny static JSON the browser checks before reusing its IndexedDB copy of
// /api/search-index. Same cache lifetime and tag as that route.
export const dynamic = "force-static";
export const revalidate = 604800;

export async function GET() {
  return NextResponse.json({ version: await getDataVersionServer() });
}
