/**
 * Shared data types. Server components page / aggregate the artifact list
 * (lib/serverArtifacts.ts) and pass only the slices each page needs. The one
 * exception is the search index (/api/search-index, IndexArtifact), which the
 * browser downloads once and keeps in IndexedDB (lib/clientIndex.ts).
 */

export type Artifact = {
  id: string;
  name: string;
  short_description: string;
  description: string;
  /** Numeric category ids (see lib/consts/categories.ts) */
  categories: number[];
  main_image: string;
  supporting_images?: string[];
  sources?: string[];
  source_url?: string;
  author: string;
  contributor: string;
  artifact_date: string;
  /** ISO timestamp from Supabase (artifacts.created_at) */
  created_at?: string;
  public_date: string; // dd/mm/yyyy, derived from created_at
  location: string;
  coordinates?: string; // "lat, lng"
  colors?: string; // space separated hex colors
  collections?: string[];
};

/** The fields an ArtifactCard needs; what list pages send to the browser. */
export type ArtifactSummary = Pick<
  Artifact,
  "id" | "name" | "short_description" | "categories" | "main_image" | "artifact_date"
>;

/** One marker on /map. */
export type MapArtifact = Pick<
  Artifact,
  "id" | "name" | "short_description" | "main_image" | "artifact_date" | "location"
> & { coords: [number, number] };

export type Collection = {
  id: string;
  name: string;
  description: string;
};

/** Collection card: no artifact list, just the count and the cover. */
export type CollectionSummary = Collection & {
  count: number;
  coverImage?: string;
};

export type CollectionWithArtifacts = Collection & {
  artifacts: ArtifactSummary[];
  coverImage?: string;
};

/** Aggregates for the home page dashboard, computed on the server. */
export type HomeStats = {
  total: number;
  /** category id -> number of artifacts */
  categoryCounts: Record<number, number>;
};

/** "Same collection" / "similar" blocks of the artifact page. */
export type RelatedArtifacts = {
  /** id -> name of every collection the artifact belongs to */
  collectionNames: Record<string, string>;
  /** First 12, A-Z */
  sameCollection: ArtifactSummary[];
  sameCollectionTotal: number;
  similar: ArtifactSummary[];
};

/** Artifact fields the search (lib/search.ts, getFilteredArtifacts) reads. */
export type IndexArtifact = Pick<
  Artifact,
  | "id"
  | "name"
  | "short_description"
  | "description"
  | "categories"
  | "main_image"
  | "author"
  | "artifact_date"
  | "location"
  | "colors"
>;

/** /api/search-index: the browser-side copy, stored in IndexedDB by version. */
export type SearchIndexPayload = {
  version: string;
  artifacts: IndexArtifact[];
  /** artifact id -> multilingual keywords (lib/searchKeywords.ts) */
  keywords: Record<string, string>;
};

export type SearchPage = {
  items: ArtifactSummary[];
  total: number;
  page: number;
  totalPages: number;
  pageSize: number;
};
