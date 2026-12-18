import type { MetadataRoute } from "next";

// This app only serves /admin and /api/*. Crawlers may visit the old public
// URLs: they 301 to the static site (next.config.ts), which has its own robots.txt.
export default function robots(): MetadataRoute.Robots {
  return {
    rules: [{ userAgent: "*", allow: "/", disallow: ["/admin", "/api/admin"] }],
  };
}
