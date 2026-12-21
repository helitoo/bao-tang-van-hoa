/**
 * Static site generator: reads Supabase once, renders every public page to
 * HTML into site-out/, ready for `wrangler pages deploy site-out`.
 * Run through site/run.mjs (npm run site:build). See docs in site/README.md.
 *
 * Every page is rendered with React on the build machine and hydrated in the
 * browser by site/client.tsx with the same props (embedded as JSON).
 * The output is deterministic (no build time in it): an unchanged page gives
 * the same bytes, so Cloudflare re-uploads only the pages that changed.
 */
import fs from "node:fs";
import path from "node:path";
import { renderToString } from "react-dom/server";

import type { Artifact, CollectionWithArtifacts } from "@/contexts/artifact";
import {
  buildCollectionsWithArtifacts,
  fetchArtifactsServer,
  fetchCollectionsServer,
  getHomeStatsServer,
  getRelatedArtifactsServer,
  toArtifactSummary,
  toCollectionSummary,
  toMapArtifacts,
} from "@/lib/serverArtifacts";
import { getSourceImgUrl } from "@/lib/imgProcessor";
import { getCategoryName } from "@/lib/consts/categories";
import { llmsTxt, llmsFullTxt } from "./llms";

import { __setServerPath } from "./shims/navigation";
import { relatedForAll } from "./related";
import { Shell, SITE, dict } from "./views/common";
import type { ViewName } from "./views";
import Home from "./views/home";
import ArtifactPage from "./views/artifact";
import Collections from "./views/collections";
import Collection, {
  COLLECTION_PAGE_SIZE,
  collectionPath,
} from "./views/collection";
import MapPage from "./views/map";
import SearchPage from "./views/search";
import SavedPage from "./views/saved";
import TimelinePage from "./views/timeline";
import Badge from "./views/badge";
import DownloadPage from "./views/download";
import References from "./views/references";
import SupportingPage from "./views/supporting";
import NotFound from "./views/notFound";

const OUT = path.resolve(process.env.SITE_OUT || "site-out");
const API = process.env.NEXT_PUBLIC_API_URL || "https://app.haccollection.com";
// Cloudflare Pages Free: 20,000 files, 25 MiB per file
const FILE_WARN = 18_000;
const FILE_MAX = 19_500;
const SIZE_MAX = 25 * 1024 * 1024;
const SITEMAP_CHUNK = 10_000;
// Test deployments (e.g. *.pages.dev before the domain is set up): keep them out
// of search engines, they would duplicate haccollection.com
const NOINDEX = Boolean(process.env.SITE_NOINDEX);

// Each view takes its own props; page() passes the matching ones
const VIEWS = {
  home: Home,
  artifact: ArtifactPage,
  collections: Collections,
  collection: Collection,
  map: MapPage,
  search: SearchPage,
  saved: SavedPage,
  timeline: TimelinePage,
  badge: Badge,
  download: DownloadPage,
  references: References,
  supporting: SupportingPage,
  notFound: NotFound,
} as unknown as Record<ViewName, React.ComponentType<object>>;

type Assets = { js: string; css: string };
type Meta = {
  title?: string;
  description: string;
  path: string;
  image?: string;
  type?: "website" | "article";
  keywords?: string[];
  noindex?: boolean;
  canonical?: boolean;
};

// ------------------------------------------------------------------ html
const esc = (s: string) =>
  s
    .replace(/&/g, "&amp;")
    .replace(/"/g, "&quot;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;");
const json = (v: unknown) => JSON.stringify(v).replace(/</g, "\\u003c");

const OG_IMAGE = `${SITE}/bgs/og-vi.png`;
const SITE_LD = [
  {
    "@context": "https://schema.org",
    "@type": "WebSite",
    name: dict.museum_name,
    url: SITE,
    inLanguage: "vi",
    potentialAction: {
      "@type": "SearchAction",
      target: `${SITE}/search?query={search_term_string}`,
      "query-input": "required name=search_term_string",
    },
  },
  {
    "@context": "https://schema.org",
    "@type": "Museum",
    name: dict.museum_name,
    alternateName: dict.museum_sub,
    url: SITE,
    logo: `${SITE}/icon.png`,
    image: `${SITE}/bgs/bg.png`,
    description: dict.mission_desc || dict.footer_desc,
  },
];
const SITE_KEYWORDS = [
  "Hàm Anh Các",
  "含英閣",
  "Ham Anh Cac",
  "Di sản văn hóa Việt Nam",
  "Cổ vật Việt Nam",
  "Kho lưu trữ di sản số",
  "Lịch sử Việt Nam",
  "Bảo vật quốc gia",
];

/** <head> tags: site-wide defaults + the page's own title, description, image. */
function headTags(m: Meta): string {
  const title = m.title ? `${m.title} | ${dict.museum_name}` : dict.museum_name;
  const url = `${SITE}${m.path}`;
  const image = m.image || OG_IMAGE;
  const tag = (name: string, attr: "name" | "property", content?: string) =>
    content ? `<meta ${attr}="${name}" content="${esc(content)}">` : "";
  return [
    `<title>${esc(title)}</title>`,
    tag("description", "name", m.description),
    tag("keywords", "name", (m.keywords || SITE_KEYWORDS).join(",")),
    tag(
      "robots",
      "name",
      m.noindex
        ? "noindex, follow"
        : "index, follow, max-image-preview:large, max-snippet:-1",
    ),
    tag("google-site-verification", "name", "googleebf997dcf426483e"),
    m.canonical === false ? "" : `<link rel="canonical" href="${esc(url)}">`,
    tag("og:title", "property", title),
    tag("og:description", "property", m.description),
    tag("og:url", "property", url),
    tag("og:site_name", "property", dict.museum_name),
    tag("og:locale", "property", "vi_VN"),
    tag("og:type", "property", m.type || "website"),
    tag("og:image", "property", image),
    tag("twitter:card", "name", "summary_large_image"),
    tag("twitter:title", "name", title),
    tag("twitter:description", "name", m.description),
    tag("twitter:image", "name", image),
  ]
    .filter(Boolean)
    .join("");
}

function page(
  view: ViewName,
  props: object,
  meta: Meta,
  assets: Assets,
): string {
  __setServerPath(meta.path || "/");
  const View = VIEWS[view];
  const body = renderToString(
    <Shell>
      <View {...props} />
    </Shell>,
  );
  return (
    "<!DOCTYPE html>" +
    '<html lang="vi"><head><meta charset="utf-8">' +
    '<meta name="viewport" content="width=device-width, initial-scale=1">' +
    headTags(meta) +
    '<link rel="icon" href="/favicon.ico">' +
    '<link rel="preconnect" href="https://fonts.googleapis.com">' +
    '<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>' +
    '<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,400..900;1,400..900&display=swap">' +
    '<style>:root{--font-montserrat:"Montserrat"}</style>' +
    `<link rel="stylesheet" href="${assets.css}">` +
    `<link rel="modulepreload" href="${assets.js}">` +
    SITE_LD.map(
      (d) => `<script type="application/ld+json">${json(d)}</script>`,
    ).join("") +
    "</head><body>" +
    `<div id="root">${body}</div>` +
    `<script id="__page" type="application/json">${json({ view, props })}</script>` +
    `<script type="module" src="${assets.js}"></script>` +
    "</body></html>"
  );
}

/** Title + description of the pages without data (were the app/[locale]/x/layout.tsx metadata). */
const PAGE_META: Record<string, Omit<Meta, "path">> = {
  "/collection": {
    title: dict.nav_collection,
    description:
      dict.collection_page_desc ||
      "Khám phá các bộ sưu tập chuyên đề về di sản, mỹ thuật, tài liệu cổ và văn hóa Việt Nam tại Hàm Anh Các.",
  },
  "/map": {
    title: dict.nav_map,
    description:
      "Bản đồ số tương tác định vị các công trình kiến trúc cổ, di tích lịch sử và danh lam văn hóa trải dài khắp Việt Nam.",
  },
  "/search": {
    title: dict.nav_search,
    description:
      "Kho lưu trữ và tra cứu số hóa hiện vật văn hóa, lịch sử và cổ vật Việt Nam theo danh mục, niên đại và màu sắc.",
  },
  "/saved": {
    title: dict.nav_saved,
    description: "Danh sách hiện vật đã lưu trong bộ sưu tập cá nhân",
    noindex: true,
  },
  "/timeline": {
    title: dict.timeline_title || dict.nav_timeline,
    description:
      "Sơ đồ niên biểu tham quan lịch sử Việt Nam qua các triều đại dựng nước, giữ nước và các mốc thời kỳ lịch sử tiêu biểu.",
  },
  "/badge": {
    title: dict.nav_badge,
    description:
      "Hệ thống huy hiệu văn hóa và chứng nhận thành tích khám phá các bảo vật, di sản văn hóa Việt Nam.",
  },
  "/references": {
    title: dict.nav_references,
    description:
      "Thư viện tư liệu số, cổ thư, điển tịch, hệ thống bảo tàng và cộng đồng nghiên cứu cổ phong di sản văn hóa Việt Nam.",
  },
  "/supporting": {
    title: dict.contribute_title,
    description: dict.contribute_meta_desc,
  },
  "/download": {
    title: dict.nav_download,
    description:
      "Tải dữ liệu mở (Open Data) về kho lưu trữ hiện vật văn hóa Việt Nam dưới định dạng CSV hoặc TXT phục vụ nghiên cứu và AI Prompting.",
  },
};
const pageMeta = (p: string): Meta => ({ ...PAGE_META[p], path: p });

function artifactMeta(a: Artifact): Meta {
  return {
    title: `${a.name} (${a.original_date || "Cổ vật di sản"})`,
    description:
      a.short_description || a.description?.slice(0, 160) || dict.footer_desc,
    path: `/artifact/${a.id}`,
    image: getSourceImgUrl(a.main_image, 1200),
    type: "article",
    keywords: [
      a.name,
      a.original_date,
      a.location,
      ...(a.categories || []).map((id) => getCategoryName(id, "vi")),
      "di sản văn hóa Việt Nam",
      "Hàm Anh Các",
      "Ham Anh Cac",
      "含英閣",
      "cổ vật Việt Nam",
    ].filter(Boolean) as string[],
  };
}

function collectionMetaOf(
  c: CollectionWithArtifacts,
  total: number,
  page: number,
): Meta {
  return {
    title: `${c.name}${page > 1 ? ` (trang ${page})` : ""} | ${dict.nav_collection}`,
    description:
      c.description?.slice(0, 160) ||
      `Bộ sưu tập ${c.name} gồm ${total} hiện vật tại Hàm Anh Các.`,
    path: collectionPath(c.id, page),
    image: c.coverImage ? getSourceImgUrl(c.coverImage, 1200) : undefined,
    type: "article",
    keywords: [c.name, "Bộ sưu tập", "Di sản Việt Nam", "Hàm Anh Các"],
  };
}

// ------------------------------------------------------------------ data
function synthesize(real: Artifact[], total: number): Artifact[] {
  // Copies with new ids, to measure build time and file count at scale
  const maxId = Math.max(...real.map((a) => Number(a.id)));
  const out = [...real];
  for (let k = 1; out.length < total; k++) {
    const src = real[k % real.length];
    out.push({ ...src, id: String(maxId + k), name: `${src.name} #${k}` });
  }
  return out.sort((x, y) => Number(y.id) - Number(x.id));
}

// ------------------------------------------------------------------ main
async function main() {
  const args = process.argv.slice(2);
  const synthetic = Number(args[args.indexOf("--synthetic") + 1]) || 0;
  const verify = args.includes("--verify-related");
  const t0 = Date.now();
  const lap = (label: string) =>
    console.log(`${((Date.now() - t0) / 1000).toFixed(1)}s  ${label}`);

  const assets = JSON.parse(process.env.SITE_ASSETS || "null") as Assets | null;
  if (!assets)
    throw new Error(
      "Run through site/run.mjs (it builds the JS and CSS first)",
    );

  // fetch* return [] instead of failing: never publish an empty site
  const [realArtifacts, rawCollections, stats] = await Promise.all([
    fetchArtifactsServer(),
    fetchCollectionsServer(),
    getHomeStatsServer(),
  ]);
  if (realArtifacts.length === 0 || stats.total === 0) {
    throw new Error(
      "Supabase returned no artifacts (unreachable or paused?): nothing written",
    );
  }
  const artifacts = synthetic
    ? synthesize(realArtifacts, synthetic)
    : realArtifacts;
  const collections = buildCollectionsWithArtifacts(rawCollections, artifacts);
  lap(`data: ${artifacts.length} artifacts, ${collections.length} collections`);

  const related = relatedForAll(
    artifacts,
    new Map(rawCollections.map((c) => [c.id, c.name])),
  );
  lap("related artifacts");
  if (verify && synthetic)
    throw new Error("--verify-related checks the real data: drop --synthetic");
  if (verify) {
    // relatedForAll must give exactly what the artifact pages showed so far
    for (const a of realArtifacts) {
      const want = JSON.stringify(await getRelatedArtifactsServer(a));
      if (JSON.stringify(related.get(a.id)) !== want) {
        throw new Error(`related artifacts differ for ${a.id}`);
      }
    }
    lap(`related artifacts verified on ${realArtifacts.length} artifacts`);
  }

  // site/run.mjs emptied OUT and wrote assets/ into it
  const files: { file: string; size: number }[] = [];
  const write = (file: string, content: string | Buffer) => {
    const full = path.join(OUT, file);
    fs.mkdirSync(path.dirname(full), { recursive: true });
    fs.writeFileSync(full, content);
    files.push({ file, size: Buffer.byteLength(content) });
  };

  // Pages
  const latest = artifacts.reduce<Artifact | undefined>(
    (best, a) =>
      !best || (a.created_at || "") > (best.created_at || "") ? a : best,
    undefined,
  );
  const collectionSummaries = collections.map(toCollectionSummary);
  write(
    "index.html",
    page(
      "home",
      {
        stats,
        newestCollections: [...collectionSummaries]
          .sort((a, b) => Number(b.id) - Number(a.id))
          .slice(0, 6),
        newestArtifacts: artifacts.slice(0, 12).map(toArtifactSummary),
      },
      { description: dict.footer_desc, path: "" },
      assets,
    ),
  );
  write(
    "collection.html",
    page(
      "collections",
      { collections: collectionSummaries },
      pageMeta("/collection"),
      assets,
    ),
  );
  const single: [ViewName, string, object?][] = [
    ["map", "/map"],
    ["search", "/search"],
    ["saved", "/saved"],
    ["timeline", "/timeline"],
    ["badge", "/badge"],
    ["references", "/references"],
    ["supporting", "/supporting"],
    [
      "download",
      "/download",
      { latestPublicDate: latest?.public_date, totalArtifacts: stats.total },
    ],
  ];
  for (const [view, p, props] of single) {
    write(`${p.slice(1)}.html`, page(view, props || {}, pageMeta(p), assets));
  }
  write(
    "404.html",
    page(
      "notFound",
      {},
      {
        title: "404",
        description: dict.footer_desc,
        path: "/404",
        noindex: true,
        canonical: false,
      },
      assets,
    ),
  );
  for (const c of collections) {
    const total = c.artifacts.length;
    const pages = Math.ceil(total / COLLECTION_PAGE_SIZE);
    for (let p = 1; p <= pages; p++) {
      const start = (p - 1) * COLLECTION_PAGE_SIZE;
      const col = {
        ...c,
        artifacts: c.artifacts
          .slice(start, start + COLLECTION_PAGE_SIZE)
          .map(toArtifactSummary),
      };
      const props = { collection: col, total, page: p, pages };
      write(
        `${collectionPath(c.id, p).slice(1)}.html`,
        page("collection", props, collectionMetaOf(col, total, p), assets),
      );
    }
  }
  lap("home, collections, single pages");
  for (const a of artifacts) {
    write(
      `artifact/${a.id}.html`,
      page(
        "artifact",
        { artifact: a, related: related.get(a.id) },
        artifactMeta(a),
        assets,
      ),
    );
  }
  lap(`${artifacts.length} artifact pages`);

  // Data and text files
  write("data/map.json", JSON.stringify(toMapArtifacts(artifacts)));
  write("llms.txt", llmsTxt(SITE, API));
  write("llms-full.txt", llmsFullTxt(SITE, realArtifacts));

  const urls: { loc: string; lastmod?: string }[] = [
    "",
    "/collection",
    "/search",
    "/map",
    "/timeline",
    "/references",
    "/badge",
    "/download",
    "/supporting",
  ].map((p) => ({ loc: `${SITE}${p}` }));
  for (const c of collections) {
    const pages = Math.ceil(c.artifacts.length / COLLECTION_PAGE_SIZE);
    for (let p = 1; p <= pages; p++)
      urls.push({ loc: `${SITE}${collectionPath(c.id, p)}` });
  }
  for (const a of artifacts) {
    urls.push({
      loc: `${SITE}/artifact/${a.id}`,
      lastmod: a.created_at?.slice(0, 10),
    });
  }
  const chunks = Math.ceil(urls.length / SITEMAP_CHUNK);
  for (let i = 0; i < chunks; i++) {
    const entries = urls
      .slice(i * SITEMAP_CHUNK, (i + 1) * SITEMAP_CHUNK)
      .map(
        (u) =>
          `<url><loc>${esc(u.loc)}</loc>${u.lastmod ? `<lastmod>${u.lastmod}</lastmod>` : ""}</url>`,
      )
      .join("\n");
    write(
      `sitemap-${i}.xml`,
      `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${entries}\n</urlset>\n`,
    );
  }
  write(
    "sitemap.xml",
    `<?xml version="1.0" encoding="UTF-8"?>\n<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${Array.from(
      { length: chunks },
      (_, i) => `<sitemap><loc>${SITE}/sitemap-${i}.xml</loc></sitemap>`,
    ).join("\n")}\n</sitemapindex>\n`,
  );
  write(
    "robots.txt",
    (NOINDEX
      ? ["User-agent: *", "Disallow: /", ""]
      : [
          "User-agent: *",
          "Allow: /",
          "Disallow: /saved",
          "Disallow: /search?",
          "",
          `Sitemap: ${SITE}/sitemap.xml`,
          "",
        ]
    ).join("\n"),
  );
  write(
    "_headers",
    [
      ...(NOINDEX ? ["/*", "  X-Robots-Tag: noindex", ""] : []),
      "/assets/*",
      "  Cache-Control: public, max-age=31536000, immutable",
      "/data/*",
      "  Cache-Control: public, max-age=600",
      "",
    ].join("\n"),
  );
  // Old URLs with a language prefix, for links that still point at them
  write(
    "_redirects",
    ["vi", "en", "fr", "zh", "ja", "ko"]
      .flatMap((l) => [`/${l} / 301`, `/${l}/* /:splat 301`])
      .join("\n") + "\n",
  );

  // Static files of the Next app (images, verification file), not the admin ones
  for (const entry of fs.readdirSync("public", {
    recursive: true,
    withFileTypes: true,
  })) {
    if (!entry.isFile()) continue;
    const rel = path
      .relative("public", path.join(entry.parentPath, entry.name))
      .replace(/\\/g, "/");
    if (rel.startsWith("admin/")) continue;
    write(rel, fs.readFileSync(path.join("public", rel)));
  }
  write("favicon.ico", fs.readFileSync("app/favicon.ico"));

  // Cloudflare Pages limits (the JS/CSS in assets/ were written by run.mjs)
  const assetFiles = fs.readdirSync(path.join(OUT, "assets"));
  const total = files.length + assetFiles.length;
  const biggest = files.reduce((a, b) => (b.size > a.size ? b : a));
  const bytes = files.reduce((s, f) => s + f.size, 0);
  lap(
    `${total} files (${assetFiles.length} in assets/), ${(bytes / 1e6).toFixed(1)} MB, biggest ${biggest.file} ${(biggest.size / 1e6).toFixed(2)} MB`,
  );
  const tooBig = files.filter((f) => f.size > SIZE_MAX);
  if (tooBig.length)
    throw new Error(`Over 25 MiB: ${tooBig.map((f) => f.file).join(", ")}`);
  if (total > FILE_MAX)
    throw new Error(
      `${total} files: over ${FILE_MAX} (Cloudflare Pages Free allows 20,000)`,
    );
  if (total > FILE_WARN)
    console.warn(
      `WARNING: ${total} files, close to the 20,000 limit of Cloudflare Pages Free`,
    );
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
