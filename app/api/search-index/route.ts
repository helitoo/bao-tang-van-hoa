import { NextResponse } from "next/server";
import { getSearchIndexServer } from "@/lib/serverArtifacts";

// Static JSON served from the ISR cache: built once per data change, never per
// request. Publish (revalidateTag "artifacts") refreshes it with the pages.
// Keep revalidate equal to app/[locale]/layout.tsx.
export const dynamic = "force-static";
export const revalidate = 604800;

export async function GET() {
  return NextResponse.json(await getSearchIndexServer());
}
