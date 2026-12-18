#!/usr/bin/env node
// Turns the OCR of one archive.org book into two CSV files that match the
// tables of supabase/migrations/20261221000000_books.sql:
//   book.sql        both inserts in one file for the Supabase SQL editor
//   books.csv       one row, imported first (the id is made by Supabase)
//   book_pages.csv  one row per scanned page, with the id given by --book-id
//
// It reads only the files archive.org already publishes for the item
// (<id>_djvu.xml or <id>_hocr.html, <id>_page_numbers.json, metadata), runs no
// OCR itself, needs no package and no secret, and writes nothing to Supabase.
// Every page is set to status "review": a person checks a page against its
// image before setting it to "ok" (docs/reference-book-data-contract.md).
//
//   node scripts/books/archive-org-to-csv.mjs --id lerituelfunerair00dumo \
//     --language fr --book-id 1 --out data/books/lerituelfunerair00dumo
//
// --from-dir <dir> reads the files from a folder instead of the network.

import fs from "node:fs";
import path from "node:path";
import { pathToFileURL } from "node:url";

const HELP = `Usage: node scripts/books/archive-org-to-csv.mjs --id <archive.org id> --language fr|vi --book-id <n> [options]

  --id <id>               archive.org identifier, e.g. lerituelfunerair00dumo
  --language fr|vi        main language of the book text
  --book-id <n>           id of the row in "books" after importing books.csv
  --out <dir>             output folder (default data/books/<id>)
  --name, --translated-name, --author, --date
                          override the metadata from archive.org
  --from-dir <dir>        read <id>_djvu.xml or <id>_hocr.html,
                          <id>_page_numbers.json and metadata.json from <dir>
  --max-pages <n>         keep only the first n pages (for a short sample)`;

const ARCHIVE = "https://archive.org";
const HAN = /[㐀-鿿豈-﫿\u{20000}-\u{3134f}]/u;

function parseArgs(argv) {
  const opts = {};
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === "-h" || a === "--help") opts.help = true;
    else if (a.startsWith("--")) {
      const v = argv[i + 1];
      if (v === undefined || v.startsWith("--")) throw new Error(`missing value for ${a}`);
      opts[a.slice(2)] = v;
      i++;
    } else throw new Error(`unknown argument ${a}`);
  }
  return opts;
}

// ---------- reading the source ----------

async function fetchText(url) {
  const res = await fetch(url, { redirect: "follow" });
  if (!res.ok) throw new Error(`${url}: HTTP ${res.status}`);
  return res.text();
}

async function loadSource(id, fromDir) {
  if (fromDir) {
    const read = (name) => {
      const p = path.join(fromDir, name);
      return fs.existsSync(p) ? fs.readFileSync(p, "utf8") : null;
    };
    return {
      metadata: JSON.parse(read("metadata.json") ?? "{}"),
      djvu: read(`${id}_djvu.xml`),
      hocr: read(`${id}_hocr.html`),
      pageNumbers: read(`${id}_page_numbers.json`),
    };
  }
  const metadata = JSON.parse(await fetchText(`${ARCHIVE}/metadata/${id}`));
  if (!metadata.files) throw new Error(`archive.org has no item "${id}"`);
  const names = new Set(metadata.files.map((f) => f.name));
  const get = async (name) => (names.has(name) ? fetchText(`${ARCHIVE}/download/${id}/${encodeURIComponent(name)}`) : null);
  const djvu = await get(`${id}_djvu.xml`);
  return {
    metadata,
    djvu,
    hocr: djvu ? null : await get(`${id}_hocr.html`),
    pageNumbers: await get(`${id}_page_numbers.json`),
  };
}

// ---------- OCR text per page ----------

function decodeEntities(s) {
  return s
    .replace(/&#x([0-9a-f]+);/gi, (_, h) => String.fromCodePoint(parseInt(h, 16)))
    .replace(/&#(\d+);/g, (_, d) => String.fromCodePoint(Number(d)))
    .replace(/&quot;/g, '"')
    .replace(/&apos;/g, "'")
    .replace(/&lt;/g, "<")
    .replace(/&gt;/g, ">")
    .replace(/&amp;/g, "&");
}

const words = (block, tag) =>
  [...block.matchAll(new RegExp(`<${tag}\\b[^>]*>([\\s\\S]*?)</${tag}>`, "g"))]
    .map((m) => decodeEntities(m[1].replace(/<[^>]+>/g, "")).trim())
    .filter(Boolean);

// One string per page: words joined by a space, lines by a new line,
// paragraphs by an empty line. Nothing is corrected or added.
function pageText(page, { paragraph, line, word }) {
  const paras = [...page.matchAll(new RegExp(`<${paragraph}\\b[\\s\\S]*?</${paragraph}>`, "g"))].map((p) =>
    [...p[0].matchAll(new RegExp(`<${line}\\b[\\s\\S]*?</${line}>`, "g"))]
      .map((l) => words(l[0], word).join(" "))
      .filter(Boolean)
      .join("\n"),
  );
  return paras.filter(Boolean).join("\n\n").normalize("NFC");
}

function pagesFromDjvu(xml) {
  // <OBJECT> is one scanned page, in the order of the scan.
  return [...xml.matchAll(/<OBJECT\b[\s\S]*?<\/OBJECT>/g)].map((m) =>
    pageText(m[0], { paragraph: "PARAGRAPH", line: "LINE", word: "WORD" }),
  );
}

function pagesFromHocr(html) {
  const starts = [...html.matchAll(/<div\b[^>]*class=["']ocr_page["'][^>]*>/g)].map((m) => m.index);
  return starts.map((start, i) => {
    const page = html.slice(start, starts[i + 1] ?? html.length);
    // hOCR has no closing tag to match per class, so cut at each opening one.
    const split = (s, cls) => {
      const re = new RegExp(`<[a-z]+\\b[^>]*class=["']${cls}["'][^>]*>`, "g");
      const at = [...s.matchAll(re)].map((m) => m.index);
      return at.map((a, j) => s.slice(a, at[j + 1] ?? s.length));
    };
    return split(page, "ocr_par")
      .map((p) =>
        split(p, "ocr_line")
          .map((l) =>
            [...l.matchAll(/<span\b[^>]*class=["']ocrx_word["'][^>]*>([\s\S]*?)<\/span>/g)]
              .map((m) => decodeEntities(m[1].replace(/<[^>]+>/g, "")).trim())
              .filter(Boolean)
              .join(" "),
          )
          .filter(Boolean)
          .join("\n"),
      )
      .filter(Boolean)
      .join("\n\n")
      .normalize("NFC");
  });
}

// Printed page numbers, when archive.org found them. Missing ones stay empty.
function labelsFrom(json, count) {
  if (!json) return Array(count).fill("");
  const pages = JSON.parse(json).pages ?? [];
  const labels = pages.map((p) => String(p.pageNumber ?? "").trim());
  return Array.from({ length: count }, (_, i) => labels[i] ?? "");
}

// ---------- CSV ----------

// null is an empty cell (NULL), "" is a quoted empty cell (empty text): an
// empty OCR page must stay "" because book_pages.content is not null.
function csvCell(v) {
  if (v === null || v === undefined) return "";
  const s = String(v);
  return s === "" || /[",\n\r]/.test(s) ? `"${s.replace(/"/g, '""')}"` : s;
}

// ---------- SQL, for the Supabase SQL editor ----------

const sqlText = (v) => (v === null || v === undefined ? "null" : `'${String(v).replace(/\0/g, "").replace(/'/g, "''")}'`);

// One transaction. The book is found by its url, so no id has to be typed,
// and running the file again adds nothing and overwrites no page.
function sqlFile(book, pages) {
  const head = `-- ${book.name}: ${pages.length} pages from ${book.url}
-- Made by scripts/books/archive-org-to-csv.mjs. Paste into the Supabase SQL editor.
begin;
insert into public.books (name, translated_name, author, publish_date, url, language)
values (${[book.name, book.translated_name, book.author, book.publish_date, book.url, book.language].map(sqlText).join(", ")})
on conflict (url) do nothing;
`;
  const rows = pages.map(
    (p) =>
      `(${p.page_no}, ${sqlText(p.page_label)}, ${sqlText(p.image_url)}, ${sqlText(p.content)}, ${sqlText(p.source)}, ${sqlText(p.status)}, ${p.has_han})`,
  );
  const body = `insert into public.book_pages (book_id, language, page_no, page_label, image_url, content, source, status, has_han)
select b.id, b.language, v.page_no, v.page_label, v.image_url, v.content, v.source, v.status, v.has_han
from public.books b, (values
${rows.join(",\n")}
) as v (page_no, page_label, image_url, content, source, status, has_han)
where b.url = ${sqlText(book.url)}
on conflict (book_id, page_no) do nothing;
commit;
`;
  return head + body;
}
const csv = (header, rows) =>
  [header, ...rows.map((r) => header.map((h) => r[h]))].map((r) => r.map(csvCell).join(",")).join("\r\n") + "\r\n";

const first = (v) => (Array.isArray(v) ? v[0] : v) ?? "";

// ---------- checks before writing (data contract, step 5) ----------

function validate(book, pages) {
  const errors = [];
  if (!book.name) errors.push("books.name is empty");
  if (!["fr", "vi"].includes(book.language)) errors.push(`books.language "${book.language}" is not fr or vi`);
  const seen = new Set();
  for (const p of pages) {
    if (seen.has(p.page_no)) errors.push(`page_no ${p.page_no} is repeated`);
    seen.add(p.page_no);
    if (!p.image_url.startsWith("https://")) errors.push(`page ${p.page_no}: image_url is not https`);
    if (p.language !== book.language) errors.push(`page ${p.page_no}: language differs from the book`);
    if (!["ocr", "tesseract", "llm", "human"].includes(p.source)) errors.push(`page ${p.page_no}: bad source`);
    if (!["ok", "review", "no_text"].includes(p.status)) errors.push(`page ${p.page_no}: bad status`);
    if (p.content !== p.content.normalize("NFC")) errors.push(`page ${p.page_no}: text is not NFC`);
  }
  if (pages.length === 0) errors.push("no page found in the OCR files");
  return errors;
}

// ---------- main ----------

export async function convert(opts) {
  const id = opts.id;
  if (!id || !/^[A-Za-z0-9._-]+$/.test(id)) throw new Error("--id must be an archive.org identifier");
  const bookId = Number(opts["book-id"]);
  if (!Number.isInteger(bookId) || bookId < 1) throw new Error("--book-id must be a whole number from 1");

  const src = await loadSource(id, opts["from-dir"]);
  let texts;
  if (src.djvu) texts = pagesFromDjvu(src.djvu);
  else if (src.hocr) texts = pagesFromHocr(src.hocr);
  else throw new Error(`"${id}" has no ${id}_djvu.xml or ${id}_hocr.html: this script only reads archive.org OCR`);

  const labels = labelsFrom(src.pageNumbers, texts.length);
  const max = opts["max-pages"] ? Number(opts["max-pages"]) : texts.length;
  const meta = src.metadata.metadata ?? {};

  const book = {
    name: (opts.name ?? first(meta.title)).normalize("NFC"),
    translated_name: opts["translated-name"]?.normalize("NFC") || null,
    author: (opts.author ?? first(meta.creator)).normalize("NFC"),
    publish_date: opts.date ?? first(meta.date),
    url: `${ARCHIVE}/details/${id}`,
    language: opts.language,
  };

  const pages = texts.slice(0, max).map((content, i) => ({
    book_id: bookId,
    language: book.language,
    page_no: i,
    page_label: labels[i] || null,
    // archive.org serves the i-th page image of the book at page/n<i>.
    image_url: `${ARCHIVE}/download/${id}/page/n${i}.jpg`,
    content,
    source: "ocr",
    // An empty OCR page may still hold text the OCR missed: keep it in review.
    status: "review",
    has_han: HAN.test(content),
  }));

  const errors = validate(book, pages);
  if (errors.length) throw new Error(errors.join("\n"));

  const out = opts.out ?? path.join("data", "books", id);
  fs.mkdirSync(out, { recursive: true });
  fs.writeFileSync(
    path.join(out, "books.csv"),
    csv(["name", "translated_name", "author", "publish_date", "url", "language"], [book]),
  );
  fs.writeFileSync(
    path.join(out, "book_pages.csv"),
    csv(["book_id", "language", "page_no", "page_label", "image_url", "content", "source", "status", "has_han"], pages),
  );

  fs.writeFileSync(path.join(out, "book.sql"), sqlFile(book, pages));

  const chars = pages.reduce((n, p) => n + p.content.length, 0);
  return {
    out,
    pages: pages.length,
    empty: pages.filter((p) => !p.content).length,
    labelled: pages.filter((p) => p.page_label).length,
    han: pages.filter((p) => p.has_han).length,
    chars,
  };
}

// pathToFileURL: on Windows the path is E:\... and the URL file:///E:/...
if (process.argv[1] && import.meta.url === pathToFileURL(path.resolve(process.argv[1])).href) {
  try {
    const opts = parseArgs(process.argv.slice(2));
    if (opts.help || !opts.id) {
      console.log(HELP);
      process.exit(opts.help ? 0 : 1);
    }
    const r = await convert(opts);
    console.log(
      `${r.pages} pages written to ${r.out} (${r.empty} without OCR text, ${r.labelled} with a printed number, ${r.han} with Han characters, ${r.chars} characters).`,
    );
    console.log("Either paste book.sql into the Supabase SQL editor (finds the book id by itself),");
    console.log("or import books.csv, check that its id is the --book-id you gave, then import book_pages.csv.");
  } catch (e) {
    console.error(`Error: ${e.message}`);
    process.exit(1);
  }
}
