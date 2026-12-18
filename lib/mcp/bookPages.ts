/**
 * search_book_pages: full-text search inside the scanned reference books,
 * page by page, through the SQL function public.search_book_pages of
 * supabase/migrations/20261221000000_books.sql (tables books, book_pages).
 *
 * Until that migration runs and pages are loaded, the function does not exist:
 * the tool then says so instead of failing, and the rest of the server works.
 *
 * Cost: one RPC per uncached call (Postgres does the ranking, no Vercel CPU
 * beyond JSON), no Next.js Data Cache entry, so no ISR write. Results go
 * through the in-memory cache of server.ts like every tool.
 */

import { getSupabase } from "@/lib/supabase";
import type { Reference } from "@/lib/references";
import { booksNamedIn } from "./sources";

export const MAX_BOOK_QUERIES = 4;
export const MAX_BOOK_PAGES = 10;
const MAX_PAGE_TEXT = 1500;

export type BookPageRow = {
  book_id: number;
  book_name: string;
  page_no: number;
  page_label: string | null;
  image_url: string;
  content: string;
  source: string;
  status: string;
  has_han: boolean;
  score: number;
};

/** Postgres / PostgREST codes meaning "the books migration has not run". */
const NOT_INSTALLED = new Set(["PGRST202", "PGRST205", "42883", "42P01"]);

export class BooksNotInstalled extends Error {}

export async function searchBookPages(queries: string[], bookId: number | null, max: number): Promise<BookPageRow[]> {
  const { data, error } = await getSupabase().rpc("search_book_pages", {
    queries,
    in_book: bookId,
    max_rows: max,
  });
  if (error) {
    if (NOT_INSTALLED.has(error.code ?? "")) throw new BooksNotInstalled(error.message);
    throw new Error(`search_book_pages: ${error.message}`);
  }
  return (data ?? []) as BookPageRow[];
}

/** One page as returned to the agent: the text is cut, the image is the proof. */
export function pageOut(row: BookPageRow, referenceOf: (name: string) => Reference | undefined) {
  const text = row.content || "";
  const ref = referenceOf(row.book_name);
  return {
    book_id: row.book_id,
    book: row.book_name,
    reference_id: ref?.id,
    page_no: row.page_no,
    page_label: row.page_label ?? undefined,
    image_url: row.image_url,
    text: text.length > MAX_PAGE_TEXT ? `${text.slice(0, MAX_PAGE_TEXT).trimEnd()}…` : text,
    text_cut: text.length > MAX_PAGE_TEXT || undefined,
    text_source: row.source,
    status: row.status,
    // review: unchecked OCR, quote only after looking at the image
    quote_ok: row.status === "ok",
    has_han: row.has_han || undefined,
    score: Math.round(row.score * 1000) / 1000,
  };
}

export const referenceOfBookName = (name: string) => booksNamedIn(name)[0];
