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
  original_author: string | null;
  photographer: string | null;
  archive: string | null;
  contributor: string | null;
  original_date: string | null;
  publish_date: string | null;
  location: string | null;
  coordinates: number[] | null;
  colors: string[] | null;
  status: ArtifactStatus;
  category_ids: number[];
  collection_ids: number[];
}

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
    a.archive,
    a.contributor,
    a.original_date,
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

// ------------------------------------------------------- batch tools
export const BATCH_TOOLS = ["colors", "gps"] as const;
export type BatchToolId = (typeof BATCH_TOOLS)[number];

/** Whether a batch tool still has work to do on this artifact. */
export const BATCH_NEEDS: Record<BatchToolId, (a: AdminArtifact) => boolean> = {
  colors: (a) => !!a.main_image_url?.trim() && isEmpty(a.colors),
  gps: (a) => canGeocode(a.category_ids, a.location) && isEmpty(a.coordinates),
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
