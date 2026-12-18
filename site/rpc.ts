/**
 * Browser calls to the public Supabase RPCs (supabase/migrations/2026121*),
 * with the publishable key: RLS only lets it read public artifacts.
 * Both values are inlined by site/build.tsx.
 */
export async function rpc<T>(name: string, args: Record<string, unknown> = {}): Promise<T> {
  const res = await fetch(`${process.env.SUPABASE_URL}/rest/v1/rpc/${name}`, {
    method: "POST",
    headers: {
      apikey: process.env.SUPABASE_PUBLISHABLE_KEY || "",
      "Content-Type": "application/json",
    },
    body: JSON.stringify(args),
  });
  if (!res.ok) throw new Error(`rpc ${name}: ${res.status}`);
  return res.json() as Promise<T>;
}

export type CardRow = {
  id: number;
  name: string;
  short_description: string | null;
  main_image_url: string;
  artifact_date: string | null;
  categories: number[];
  total?: number;
};

export function toSummary(r: CardRow) {
  return {
    id: String(r.id),
    name: r.name,
    short_description: r.short_description || "",
    categories: r.categories,
    main_image: r.main_image_url,
    artifact_date: r.artifact_date || "",
  };
}
