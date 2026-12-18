import type { MetadataRoute } from "next";
import { locales } from "@/lib/lang";

// Artifact and collection pages declare /vi as canonical: keep crawlers off the
// other locale copies, each of which would be rendered and cached separately.
const NON_VI_DETAIL_PAGES = locales
  .filter((l) => l !== "vi")
  .flatMap((l) => [`/${l}/artifact/`, `/${l}/collection/`]);
// Search result pages: one URL per filter combination, all the same static page
// The browser search index is data for the site's own pages, not for crawlers
const DISALLOW = [
  "/*/saved",
  "/*/search?",
  "/admin",
  "/api/admin",
  "/api/search-index",
  "/api/data-version",
  ...NON_VI_DETAIL_PAGES,
];

export default function robots(): MetadataRoute.Robots {
  const baseUrl = process.env.NEXT_PUBLIC_SITE_URL || "https://btvh.vercel.app";

  return {
    rules: [
      {
        userAgent: "*",
        allow: [
          "/",
          "/api/artifacts",
          "/api/mcp",
          "/llms.txt",
          "/llms-full.txt",
        ],
        disallow: DISALLOW,
      },
      {
        userAgent: [
          "Googlebot",
          "Googlebot-Image",
          "Bingbot",
          "YandexBot",
        ],
        allow: "/",
        disallow: DISALLOW,
      },
      {
        userAgent: [
          "GPTBot",
          "ChatGPT-User",
          "OAI-SearchBot",
          "ClaudeBot",
          "anthropic-ai",
          "PerplexityBot",
          "Google-Extended",
          "Applebot",
          "Applebot-Extended",
          "cohere-ai",
        ],
        allow: [
          "/",
          "/llms.txt",
          "/llms-full.txt",
          "/api/artifacts",
          "/api/mcp",
        ],
        disallow: DISALLOW,
      },
    ],
    sitemap: `${baseUrl}/sitemap.xml`,
    host: baseUrl,
  };
}
