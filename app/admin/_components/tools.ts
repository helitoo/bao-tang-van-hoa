"use client";

// Pure checks live in lib/adminTypes (the server uses them too)
export { canGeocode } from "@/lib/adminTypes";

/**
 * The admin tools, shared by the artifact dialog (fills the form only)
 * and the batch sidebar (saves right away).
 */
type FetchJson = <T>(url: string, init?: RequestInit) => Promise<T>;

const post = (body: unknown): RequestInit => ({ method: "POST", body: JSON.stringify(body) });

// ------------------------------------------------------------- colors
export async function generateColors(fetchJson: FetchJson, imageUrl: string): Promise<string[]> {
  const { colors } = await fetchJson<{ colors: string[] }>("/api/admin/tools/colors", post({ url: imageUrl }));
  return colors;
}

// ---------------------------------------------------------------- GPS
export type GeocodeResult = { coordinates: [number, number]; place: string; query: string } | null;

export async function generateGps(
  fetchJson: FetchJson,
  name: string | null,
  location: string | null,
): Promise<GeocodeResult> {
  const r = await fetchJson<{ coordinates: [number, number] | null; place?: string; query?: string }>(
    "/api/admin/tools/geocode",
    post({ name, location }),
  );
  return r.coordinates ? { coordinates: r.coordinates, place: r.place || "", query: r.query || "" } : null;
}
