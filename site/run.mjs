// npm run site:build [-- --synthetic 50000] [-- --verify-related]
// 1. browser JS (esbuild) + CSS (Tailwind) into site-out/assets
// 2. bundle site/build.tsx for Node and run it: every page into site-out/
import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";
import { pathToFileURL } from "node:url";
import * as esbuild from "esbuild";
import postcss from "postcss";
import tailwind from "@tailwindcss/postcss";

const root = process.cwd();
const OUT = path.resolve(process.env.SITE_OUT || "site-out");
// SITE_URL: where the static site is served; API_URL: the Vercel app (MCP, admin, /api/*)
const SITE = (
  process.env.SITE_URL ||
  process.env.NEXT_PUBLIC_SITE_URL ||
  "https://haccollection.com"
).replace(/\/$/, "");
const API = (process.env.API_URL || "https://app.haccollection.com").replace(
  /\/$/,
  "",
);
process.env.NEXT_PUBLIC_SITE_URL = SITE;
process.env.NEXT_PUBLIC_API_URL = API;
for (const k of ["SUPABASE_URL", "SUPABASE_PUBLISHABLE_KEY"]) {
  if (!process.env[k])
    throw new Error(`Missing ${k} (put it in .env or the environment)`);
}

const shim = (f) => path.join(root, "site", "shims", f);
const ALIASES = {
  "next/link": shim("link.tsx"),
  "next/navigation": shim("navigation.ts"),
  "next/cache": shim("cache.ts"),
  "next/dynamic": shim("dynamic.tsx"),
  "next/server": shim("server.ts"),
  "@/lib/lang": shim("lang.ts"),
};

function resolveSource(base) {
  for (const ext of ["", ".ts", ".tsx", ".json", "/index.ts", "/index.tsx"]) {
    if (fs.existsSync(base + ext) && fs.statSync(base + ext).isFile())
      return base + ext;
  }
  throw new Error(`Cannot resolve ${base}`);
}

const aliases = {
  name: "site-aliases",
  setup(b) {
    b.onResolve({ filter: /^(next\/[a-z]+|@\/lib\/lang)$/ }, (a) => {
      if (ALIASES[a.path]) return { path: ALIASES[a.path] };
      return {
        errors: [{ text: `${a.path} has no static-site shim (site/shims)` }],
      };
    });
    b.onResolve({ filter: /^react$/ }, (a) =>
      a.importer.replace(/\\/g, "/").endsWith("lib/serverArtifacts.ts")
        ? { path: shim("react-cache.ts") }
        : undefined,
    );
    // tsconfig "@/*" paths, resolved here so Node's external packages stay external
    b.onResolve({ filter: /^@\// }, (a) => ({
      path: resolveSource(path.join(root, a.path.slice(2))),
    }));
  },
};

const common = {
  bundle: true,
  jsx: "automatic",
  plugins: [aliases],
  logLevel: "warning",
  loader: { ".css": "empty" },
};

fs.rmSync(OUT, { recursive: true, force: true });
const assetsDir = path.join(OUT, "assets");

// Browser: one entry, one chunk per page kind (site/views/index.ts)
const client = await esbuild.build({
  ...common,
  entryPoints: { client: "site/client.tsx" },
  outdir: assetsDir,
  platform: "browser",
  format: "esm",
  splitting: true,
  minify: true,
  target: "es2020",
  entryNames: "[name]-[hash]",
  chunkNames: "c-[hash]",
  metafile: true,
  // Shared code reads process.env.NEXT_PUBLIC_*: values fixed at build time
  define: {
    "process.env.NODE_ENV": '"production"',
    "process.env.NEXT_PUBLIC_SITE_URL": JSON.stringify(SITE),
    "process.env.NEXT_PUBLIC_API_URL": JSON.stringify(API),
    "process.env.SUPABASE_URL": JSON.stringify(process.env.SUPABASE_URL),
    "process.env.SUPABASE_PUBLISHABLE_KEY": JSON.stringify(
      process.env.SUPABASE_PUBLISHABLE_KEY,
    ),
  },
  banner: { js: "var process=globalThis.process||{env:{}};" },
});
const entry = Object.entries(client.metafile.outputs).find(
  ([, o]) => o.entryPoint === "site/client.tsx",
)[0];
const js = `/assets/${path.basename(entry)}`;

const cssIn = path.join(root, "app", "globals.css");
const css = await postcss([tailwind({ optimize: { minify: true } })]).process(
  fs.readFileSync(cssIn, "utf8"),
  { from: cssIn },
);
const cssName = `site-${crypto.createHash("sha256").update(css.css).digest("hex").slice(0, 10)}.css`;
fs.writeFileSync(path.join(assetsDir, cssName), css.css);
process.env.SITE_ASSETS = JSON.stringify({ js, css: `/assets/${cssName}` });

// Node: the generator itself
const outfile = path.join(root, ".site-build", "build.mjs");
await esbuild.build({
  ...common,
  entryPoints: ["site/build.tsx"],
  outfile,
  platform: "node",
  format: "esm",
  packages: "external",
  target: "node22",
});
await import(pathToFileURL(outfile).href);
