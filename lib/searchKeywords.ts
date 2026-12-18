import type { Artifact } from "@/contexts/artifact";

/**
 * Multilingual search keywords per artifact (artifacts.keywords_i18n, all
 * languages joined). Kept outside the Artifact object on purpose, so they never
 * end up in the artifact pages, the API or the exports. Filled by
 * fetchArtifactsServer on the server and by lib/clientIndex.ts in the browser
 * (from /api/search-index), read by the search index (lib/search.ts).
 */
export const artifactKeywords = new WeakMap<Artifact, string>();
