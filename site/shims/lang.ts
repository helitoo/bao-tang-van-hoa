import vi from "@/lib/messages/vi.json";

// @/lib/lang for the static site: Vietnamese only
export type Locale = "vi" | "en" | "zh" | "ja" | "ko" | "fr";
export const locales = ["vi"];
export async function getLangDict() {
  return vi;
}
