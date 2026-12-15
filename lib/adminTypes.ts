/** Shared (client + server) types for the admin page. Raw DB shapes. */

import { CATEGORY_ID } from "@/lib/consts/categories";

export const ARTIFACT_STATUSES = ["ACTIVE", "PENDING", "HIDDEN"] as const;
export type ArtifactStatus = (typeof ARTIFACT_STATUSES)[number];

export interface AdminArtifact {
  id: number | null; // null = not created yet
  created_at?: string;
  /** Row version for optimistic locking (sent back unchanged on save) */
  updated_at?: string | null;
  name: string | null;
  short_description: string | null;
  description: string | null;
  main_image_url: string | null;
  supporting_image_urls: string[] | null;
  author: string | null;
  contributor: string | null;
  artifact_date: string | null;
  location: string | null;
  coordinates: number[] | null;
  colors: string[] | null;
  status: ArtifactStatus;
  category_ids: number[];
  collection_ids: number[];
  keywords_i18n: KeywordMap;
  keywords_hash: string | null;
}

// ------------------------------------------------------ search keywords
/** Languages the "Tokenize" tool translates the Vietnamese text into. */
export const KEYWORD_LOCALES = ["en", "fr", "zh", "ja", "ko"] as const;
export type KeywordLocale = (typeof KEYWORD_LOCALES)[number];
export type KeywordMap = Partial<Record<KeywordLocale, string>>;

/** The Vietnamese text that gets translated: "name. short description". */
export function keywordsSource(name: string | null, shortDescription: string | null): string {
  const parts = [name, shortDescription].map((s) => (s || "").trim()).filter(Boolean);
  return parts.join(". ");
}

/** FNV-1a of the source text: keywords whose hash differs are stale. */
export function keywordsHash(name: string | null, shortDescription: string | null): string {
  const text = keywordsSource(name, shortDescription);
  let h = 0x811c9dc5;
  for (let i = 0; i < text.length; i++) {
    h ^= text.charCodeAt(i);
    h = Math.imul(h, 0x01000193);
  }
  return (h >>> 0).toString(36);
}

/** Keeps known languages with non-empty text (trimmed, max 500 chars). */
export function cleanKeywords(v: unknown): KeywordMap {
  const out: KeywordMap = {};
  if (!v || typeof v !== "object") return out;
  for (const k of KEYWORD_LOCALES) {
    const s = (v as Record<string, unknown>)[k];
    if (typeof s === "string" && s.trim()) out[k] = s.trim().slice(0, 500);
  }
  return out;
}

export const hasKeywords = (k: KeywordMap | null | undefined) =>
  !!k && KEYWORD_LOCALES.some((l) => !!k[l]);

export interface AdminCollection {
  id: number | null;
  updated_at?: string | null;
  name: string | null;
  description: string | null;
}

export type Severity = "red" | "orange" | "pink" | null;

const isEmpty = (v: unknown) =>
  v === null ||
  v === undefined ||
  (typeof v === "string" && v.trim() === "") ||
  (Array.isArray(v) && v.length === 0);

/** Row colour: red > orange > pink (highest missing level wins). */
export function artifactSeverity(a: AdminArtifact): Severity {
  if (isEmpty(a.name) || isEmpty(a.main_image_url) || a.category_ids.length === 0) return "red";
  if (isEmpty(a.short_description) || isEmpty(a.description)) return "orange";
  const others = [
    a.author,
    a.contributor,
    a.artifact_date,
    a.location,
    a.coordinates,
    a.colors,
    a.supporting_image_urls,
  ];
  return others.some(isEmpty) ? "pink" : null;
}

export function collectionSeverity(c: AdminCollection): Severity {
  if (isEmpty(c.name)) return "red";
  if (isEmpty(c.description)) return "orange";
  return null;
}

export function fieldSeverity(field: string, value: unknown): Severity {
  if (!isEmpty(value)) return null;
  if (["name", "main_image_url", "category_ids"].includes(field)) return "red";
  if (["short_description", "description"].includes(field)) return "orange";
  return "pink";
}

// ------------------------------------------------- tool applicability
/** GPS applies only to architecture artifacts that have a location. */
export function canGeocode(categoryIds: number[], location: string | null) {
  return categoryIds.includes(CATEGORY_ID.kt) && !!(location || "").trim();
}

type TokenizeInput = {
  name: string | null;
  short_description: string | null;
  description: string | null;
  main_image_url: string | null;
  category_ids: number[];
};

const filled = (s: string | null) => !!(s || "").trim();

/**
 * Tokenize applies only to complete artifacts: image, name, at least one
 * category, description and short description. Returns the missing fields.
 */
export function tokenizeMissing(a: TokenizeInput): string[] {
  const missing: string[] = [];
  if (!filled(a.main_image_url)) missing.push("image");
  if (!filled(a.name)) missing.push("name");
  if (a.category_ids.length === 0) missing.push("category");
  if (!filled(a.description)) missing.push("description");
  if (!filled(a.short_description)) missing.push("short description");
  return missing;
}

export const canTokenize = (a: TokenizeInput) => tokenizeMissing(a).length === 0;

export const keywordsStale = (a: Pick<AdminArtifact, "name" | "short_description" | "keywords_i18n" | "keywords_hash">) =>
  hasKeywords(a.keywords_i18n) && a.keywords_hash !== keywordsHash(a.name, a.short_description);

// ------------------------------------------------------- batch tools
export const BATCH_TOOLS = ["colors", "gps", "tokenize"] as const;
export type BatchToolId = (typeof BATCH_TOOLS)[number];

/** Whether a batch tool still has work to do on this artifact. */
export const BATCH_NEEDS: Record<BatchToolId, (a: AdminArtifact) => boolean> = {
  colors: (a) => !!a.main_image_url?.trim() && isEmpty(a.colors),
  gps: (a) => canGeocode(a.category_ids, a.location) && isEmpty(a.coordinates),
  tokenize: (a) => canTokenize(a) && (!hasKeywords(a.keywords_i18n) || keywordsStale(a)),
};

// ------------------------------------------------------- table index
/**
 * What the artifacts table needs per row. The browser gets this light list
 * instead of every full artifact; a full row is loaded when it is opened.
 */
export interface AdminArtifactIndexRow {
  id: number;
  name: string | null;
  main_image_url: string | null;
  status: ArtifactStatus;
  severity: Severity;
  /** Batch tools that still have work to do on this artifact */
  todo: BatchToolId[];
}

export function toIndexRow(a: AdminArtifact & { id: number }): AdminArtifactIndexRow {
  return {
    id: a.id,
    name: a.name,
    main_image_url: a.main_image_url,
    status: a.status,
    severity: artifactSeverity(a),
    todo: BATCH_TOOLS.filter((t) => BATCH_NEEDS[t](a)),
  };
}

/** Lowercase, accents removed: "Đồng" -> "dong" (admin table search). */
export function normalize(s: string | null | undefined) {
  return (s || "")
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/đ/gi, "d")
    .toLowerCase();
}
