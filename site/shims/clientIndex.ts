import { rpc } from "../rpc";

// @/lib/clientIndex for the static site. Only RandomArtifactButton uses it
// there: it picks a random entry of what peekIndex returns, so one random id
// from the database is enough. Search and Saved have site versions (site/components).
export async function peekIndex(): Promise<{ id: string }[] | null> {
  const id = await rpc<number | null>("random_artifact_id");
  return id == null ? null : [{ id: String(id) }];
}

export function loadIndex(): never {
  throw new Error("loadIndex is not available on the static site");
}
