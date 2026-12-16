#!/usr/bin/env node
// Checks scripts/books/archive-org-to-csv.mjs on small fake archive.org files
// (scripts/books/fixtures/), without network or secret.
// With BOOKS_PG set to a connection string of an EMPTY test database, it also
// runs the books migration there, imports the two CSV files with \copy, as
// the Supabase CSV import would, and runs search_book_pages on them.
// Needs psql for that part. Never point BOOKS_PG at the Supabase project.

import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { convert } from "./archive-org-to-csv.mjs";

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, "../..");
let passed = 0;
let failed = 0;
function check(name, ok, detail = "") {
  if (ok) passed++;
  else failed++;
  console.log(`${ok ? "ok  " : "FAIL"} ${name}${!ok && detail ? `: ${detail}` : ""}`);
}

// RFC 4180, enough for the files this script writes.
function parseCsv(text) {
  const rows = [];
  let row = [];
  let cell = "";
  let quoted = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (quoted) {
      if (c === '"' && text[i + 1] === '"') {
        cell += '"';
        i++;
      } else if (c === '"') quoted = false;
      else cell += c;
    } else if (c === '"') quoted = true;
    else if (c === ",") {
      row.push(cell);
      cell = "";
    } else if (c === "\r" && text[i + 1] === "\n") {
      row.push(cell);
      rows.push(row);
      row = [];
      cell = "";
      i++;
    } else cell += c;
  }
  const [header, ...body] = rows;
  return body.map((r) => Object.fromEntries(header.map((h, i) => [h, r[i]])));
}

const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "books-check-"));
const djvuOut = path.join(tmp, "djvu");
const hocrOut = path.join(tmp, "hocr");

// ---------- djvu.xml ----------
const r = await convert({
  id: "sample",
  language: "fr",
  "book-id": "1",
  "from-dir": path.join(here, "fixtures/sample"),
  out: djvuOut,
});
const [book, ...extraBooks] = parseCsv(fs.readFileSync(path.join(djvuOut, "books.csv"), "utf8"));
const pages = parseCsv(fs.readFileSync(path.join(djvuOut, "book_pages.csv"), "utf8"));

check("one book row", book && extraBooks.length === 0);
check("book metadata from archive.org", book.name === "Le rituel funéraire des Annamites (sample)" && book.author === "Dumoutier, Gustave" && book.publish_date === "1904");
check("book url is the archive.org page", book.url === "https://archive.org/details/sample");
check("books.csv has no id column (Supabase makes it)", !("id" in book));
check("three pages in scan order", pages.length === 3 && pages.map((p) => p.page_no).join() === "0,1,2");
check("printed labels kept apart from page_no", pages.map((p) => p.page_label).join() === ",1,2");
check("image url per page", pages[1].image_url === "https://archive.org/download/sample/page/n1.jpg");
check("blank cover stays in review, not no_text", pages[0].content === "" && pages[0].status === "review");
check("every page is review and ocr", pages.every((p) => p.status === "review" && p.source === "ocr"));
check(
  "lines and paragraphs kept",
  pages[1].content === "LE RITUEL FUNÉRAIRE\ndes Annamites\n\nLe deuil (tang 喪) dure trois ans & les\nbrûle-parfums du Phu'o'ng sont allumés.",
  JSON.stringify(pages[1].content),
);
check("entities decoded, commas and quotes survive CSV", pages[2].content === 'On dit "cha me", puis l\'autel.', JSON.stringify(pages[2].content));
check("has_han only where Han characters are", pages.map((p) => p.has_han).join() === "false,true,false");
check("text is NFC", pages.every((p) => p.content === p.content.normalize("NFC")));
check("same language as the book", pages.every((p) => p.language === "fr" && p.book_id === "1"));
check("book.sql written", fs.readFileSync(path.join(djvuOut, "book.sql"), "utf8").includes("on conflict (book_id, page_no) do nothing"));
check("summary counts", r.pages === 3 && r.empty === 1 && r.labelled === 2 && r.han === 1);

// ---------- hOCR, for items without djvu.xml ----------
await convert({ id: "sample", language: "vi", "book-id": "2", "from-dir": path.join(here, "fixtures/hocr"), out: hocrOut });
const hocrPages = parseCsv(fs.readFileSync(path.join(hocrOut, "book_pages.csv"), "utf8"));
check("hOCR pages read", hocrPages.length === 2 && hocrPages[1].content === "Lễ tang\n喪禮", JSON.stringify(hocrPages.map((p) => p.content)));
check("hOCR has_han", hocrPages[1].has_han === "true" && hocrPages[1].language === "vi");

// ---------- refusals ----------
const refuses = async (name, opts, re) => {
  try {
    await convert({ id: "sample", language: "fr", "book-id": "1", "from-dir": path.join(here, "fixtures/sample"), out: path.join(tmp, "x"), ...opts });
    check(name, false, "no error");
  } catch (e) {
    check(name, re.test(e.message), e.message);
  }
};
await refuses("refuses a language other than fr or vi", { language: "lzh" }, /not fr or vi/);
await refuses("refuses a bad book id", { "book-id": "0" }, /book-id/);
await refuses("refuses an id that is not an archive.org identifier", { id: "../etc" }, /identifier/);
await refuses("refuses an item without OCR", { "from-dir": tmp }, /no sample_djvu.xml/);

// ---------- books committed under data/books/ ----------
const dataDir = path.join(root, "data/books");
const committed = fs.existsSync(dataDir)
  ? fs.readdirSync(dataDir).filter((d) => fs.existsSync(path.join(dataDir, d, "book_pages.csv")))
  : [];
for (const dir of committed) {
  const at = (f) => path.join(dataDir, dir, f);
  const [b, ...more] = parseCsv(fs.readFileSync(at("books.csv"), "utf8"));
  const ps = parseCsv(fs.readFileSync(at("book_pages.csv"), "utf8"));
  check(`${dir}: one book in books.csv`, b && more.length === 0 && ["fr", "vi"].includes(b.language) && b.name);
  check(`${dir}: page_no runs 0..${ps.length - 1}`, ps.every((p, i) => p.page_no === String(i)));
  check(`${dir}: same language and book id on every page`, ps.every((p) => p.language === b.language && p.book_id === ps[0].book_id));
  check(`${dir}: allowed source and status`, ps.every((p) => ["ocr", "tesseract", "llm", "human"].includes(p.source) && ["ok", "review", "no_text"].includes(p.status)));
  check(`${dir}: https image url per page`, ps.every((p) => p.image_url.startsWith("https://")));
  check(`${dir}: text is NFC`, ps.every((p) => p.content === p.content.normalize("NFC")));
  check(`${dir}: book.sql has the same pages`, fs.readFileSync(at("book.sql"), "utf8").startsWith(`-- ${b.name}: ${ps.length} pages from ${b.url}`));
}

// ---------- optional: real Postgres ----------
if (process.env.BOOKS_PG) {
  const psql = (sql, ...extra) => {
    const res = spawnSync("psql", [process.env.BOOKS_PG, "-v", "ON_ERROR_STOP=1", "-X", "-q", "-t", "-A", ...extra, "-c", sql], { encoding: "utf8" });
    if (res.status !== 0) throw new Error(res.stderr || res.stdout);
    return res.stdout.trim();
  };
  const already = psql("select to_regclass('public.book_pages') is not null");
  if (already === "t") throw new Error("BOOKS_PG already has book_pages: give an empty test database");
  // What Supabase already has: the extensions schema and the two API roles.
  psql(`create schema if not exists extensions;
    do $$ begin
      if not exists (select from pg_roles where rolname = 'anon') then create role anon; end if;
      if not exists (select from pg_roles where rolname = 'authenticated') then create role authenticated; end if;
    end $$;`);
  const mig = spawnSync("psql", [process.env.BOOKS_PG, "-v", "ON_ERROR_STOP=1", "-X", "-q", "-f", path.join(root, "supabase/migrations/20261210000000_books.sql")], { encoding: "utf8" });
  check("migration runs on Postgres", mig.status === 0, mig.stderr);
  const run = (file) =>
    spawnSync("psql", [process.env.BOOKS_PG, "-v", "ON_ERROR_STOP=1", "-X", "-q", "-f", file], { encoding: "utf8" });
  const copy = (table, cols, file) =>
    psql(`\\copy public.${table} (${cols}) from '${file}' with (format csv, header true)`);
  const count = () => psql("select count(*) from public.book_pages");

  // book.sql, the way for the SQL editor
  const sql1 = run(path.join(djvuOut, "book.sql"));
  check("book.sql runs", sql1.status === 0, sql1.stderr);
  check("book.sql: 1 book, 3 pages", psql("select count(*) from public.books") === "1" && count() === "3");
  psql("update public.book_pages set content = 'checked by hand', source = 'human', status = 'ok' where page_no = 2");
  const sql2 = run(path.join(djvuOut, "book.sql"));
  check(
    "book.sql run twice adds nothing and keeps a hand-checked page",
    sql2.status === 0 && count() === "3" && psql("select content from public.book_pages where page_no = 2") === "checked by hand",
    sql2.stderr,
  );

  // The two CSV files, the way for the Table Editor import
  psql("truncate public.books restart identity cascade");
  copy("books", "name, translated_name, author, publish_date, url, language", path.join(djvuOut, "books.csv"));
  check("books.csv imported, first id is 1", psql("select id from public.books") === "1");
  copy("book_pages", "book_id, language, page_no, page_label, image_url, content, source, status, has_han", path.join(djvuOut, "book_pages.csv"));
  check("book_pages.csv imported", count() === "3");
  check("blank page imported as empty text, missing label as null", psql("select count(*) from public.book_pages where content = '' and page_label is null") === "1");
  const dup = spawnSync("psql", [process.env.BOOKS_PG, "-v", "ON_ERROR_STOP=1", "-X", "-q", "-c", `\\copy public.book_pages (book_id, language, page_no, page_label, image_url, content, source, status, has_han) from '${path.join(djvuOut, "book_pages.csv")}' with (format csv, header true)`], { encoding: "utf8" });
  check("importing the same CSV twice is refused, not duplicated", dup.status !== 0 && count() === "3");

  const hit = (q) => psql(`select page_no from public.search_book_pages(array[${q}]) limit 1`);
  check("search finds a French word in another form (deuils)", hit("'deuils'") === "1");
  check("search ignores accents (funeraire)", hit("'funeraire'") === "1");
  check("search matches the colonial spelling Phu'o'ng from Phương", hit("'Phương'") === "1");
  check("search finds Han characters (喪)", hit("'喪'") === "1");
  check("search finds the quoted page (autel)", hit("'autel'") === "2");
  for (const dir of committed) {
    psql("truncate public.books restart identity cascade");
    const res = run(path.join(dataDir, dir, "book.sql"));
    const want = parseCsv(fs.readFileSync(path.join(dataDir, dir, "book_pages.csv"), "utf8")).length;
    check(`${dir}: book.sql loads ${want} pages`, res.status === 0 && count() === String(want), res.stderr);
  }
  check("public read stays read-only", psql("select has_table_privilege('anon', 'public.book_pages', 'insert')") === "f");
} else {
  console.log("skip Postgres part (set BOOKS_PG to an empty test database to run it)");
}

fs.rmSync(tmp, { recursive: true, force: true });
console.log(`\n${passed} passed, ${failed} failed`);
process.exit(failed ? 1 : 0);
