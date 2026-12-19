export const locales = ["en", "vi", "zh", "ja", "ko", "fr"];

export type Locale = "vi" | "en" | "zh" | "ja" | "ko" | "fr";


// lib/lang.ts

const dictionaries = {
  vi: () => import("@/lib/messages/vi.json"),
  en: () => import("@/lib/messages/en.json"),
  fr: () => import("@/lib/messages/fr.json"),
  zh: () => import("@/lib/messages/zh.json"),
  ja: () => import("@/lib/messages/ja.json"),
  ko: () => import("@/lib/messages/ko.json"),
};

export async function getLangDict(locale: string) {
  if (!locales.includes(locale)) locale = "vi";
  return dictionaries[locale as Locale]().then((m) => m.default);
}
