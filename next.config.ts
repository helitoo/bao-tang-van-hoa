import type { NextConfig } from "next";
import path from "path";

// The public site is static, on Cloudflare Pages (site/, docs/van-hanh.md).
// This app only serves /admin and /api/*; every old public URL redirects there.
const SITE_URL = (process.env.SITE_URL || "https://ham-anh-cac.pages.dev").replace(/\/$/, "");
const LOCALES = "vi|en|fr|zh|ja|ko";

const nextConfig: NextConfig = {
  turbopack: {
    root: path.resolve(__dirname),
  },
  // The admin page must never be indexed or used by crawlers / LLMs
  async headers() {
    const noIndex = [{ key: "X-Robots-Tag", value: "noindex, nofollow, noarchive, nosnippet" }];
    // Cross-origin isolation lets the "Tokenize" tool (public/admin/translate-worker.js)
    // run WebAssembly multi-threaded. "credentialless" still loads cross-origin images.
    const isolated = [
      ...noIndex,
      { key: "Cross-Origin-Opener-Policy", value: "same-origin" },
      { key: "Cross-Origin-Embedder-Policy", value: "credentialless" },
    ];
    // The static site posts its contribution form here
    const cors = [
      { key: "Access-Control-Allow-Origin", value: SITE_URL },
      { key: "Access-Control-Allow-Methods", value: "POST, OPTIONS" },
      { key: "Access-Control-Allow-Headers", value: "content-type" },
      { key: "Access-Control-Max-Age", value: "86400" },
      { key: "Vary", value: "Origin" },
    ];
    return [
      { source: "/api/contribute", headers: cors },
      { source: "/admin", headers: isolated },
      { source: "/admin/:path*", headers: isolated },
      { source: "/api/admin/:path*", headers: noIndex },
    ];
  },
  // Old public pages (with or without a language prefix) -> the static site, 301.
  // Done by Vercel's router: no function runs, no CPU time.
  async redirects() {
    return [
      { source: "/", destination: SITE_URL, permanent: true },
      { source: `/:locale(${LOCALES})`, destination: SITE_URL, permanent: true },
      { source: `/:locale(${LOCALES})/:path*`, destination: `${SITE_URL}/:path*`, permanent: true },
      {
        source: "/:file(sitemap.xml|llms.txt|llms-full.txt)",
        destination: `${SITE_URL}/:file`,
        permanent: true,
      },
    ];
  },
  images: {
    remotePatterns: [
      {
        protocol: "https",
        hostname: "**",
      },
      {
        protocol: "http",
        hostname: "**",
      },
    ],
  },
};

export default nextConfig;
