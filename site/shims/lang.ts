import vi from "@/lib/messages/vi.json";

// @/lib/lang for the static site: Vietnamese only (no language switcher entries)
export type Locale = "vi" | "en" | "zh" | "ja" | "ko" | "fr";
export const locales = ["vi"];
export const langLabels: { code: Locale; label: string; fullName: string }[] = [
  { code: "vi", label: "VN", fullName: "Tiếng Việt" },
];
export async function getLangDict() {
  return vi;
}
