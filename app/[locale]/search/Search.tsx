"use client";

import { useDeferredValue, useEffect, useMemo, useState, useCallback } from "react";
import { useSearchParams } from "next/navigation";
import { motion, AnimatePresence } from "framer-motion";

import type { Artifact, SearchPage } from "@/contexts/artifact";
import { Locale } from "@/lib/lang";
import { loadIndex } from "@/lib/clientIndex";
import { parseSiteUrl } from "@/lib/mcp/parseSiteUrl";
import { getFilteredArtifacts } from "@/app/[locale]/search/getFilteredArtifacts";

import SearchPanelHeader from "@/app/[locale]/search/SearchHeader";
import SearchBody from "@/app/[locale]/search/SearchBody";
import SearchResult from "@/app/[locale]/search/SearchResult";
import { type FilterSet, filterSetToParams, SEARCH_PAGE_SIZE } from "@/lib/searchFilters";

const EMPTY: FilterSet = { query: "", keywords: [], cats: [], excludeCats: [], colors: [], excludeColors: [] };

/** Applied filters + page, read from the URL (same parser as the MCP server). */
function parseUrl(locale: string, params: string): { filters: FilterSet; page: number } {
  const t = parseSiteUrl(`/${locale}/search?${params}`);
  return t?.kind === "search" ? { filters: t.filters, page: t.page } : { filters: EMPTY, page: 1 };
}

export default function Search({ locale, dict }: { locale: Locale; dict: any }) {
  // The URL holds the APPLIED filters and page. Changing them only rewrites
  // the URL (history.replaceState): no server request, results are computed
  // here on the browser copy of the index (lib/clientIndex.ts).
  const urlKey = useSearchParams().toString();
  const { filters: applied, page: currentPage } = useMemo(
    () => parseUrl(locale, urlKey),
    [locale, urlKey],
  );
  // Results follow the URL one render late: the old cards stay on screen,
  // dimmed with the spinner (isPending), while the new ones are computed
  const resultKey = useDeferredValue(urlKey);
  const shown = useMemo(() => parseUrl(locale, resultKey), [locale, resultKey]);

  // query / cats / colors...: lựa chọn đang chỉnh trên UI (chưa áp dụng),
  // đặt lại theo URL mỗi khi URL đổi (link từ nơi khác, nút reset...)
  const [query, setQuery] = useState<string>(applied.query);
  // OR keywords (?kw=, e.g. from a search link given by the MCP server); shown as removable chips
  const [keywords, setKeywords] = useState<string[]>(applied.keywords);
  const [cats, setCats] = useState<number[]>(applied.cats);
  const [excludeCats, setExcludeCats] = useState<number[]>(applied.excludeCats);
  const [colors, setColors] = useState<string[]>(applied.colors);
  const [excludeColors, setExcludeColors] = useState<string[]>(applied.excludeColors);
  const [syncedKey, setSyncedKey] = useState(urlKey);
  if (syncedKey !== urlKey) {
    setSyncedKey(urlKey);
    setQuery(applied.query);
    setKeywords(applied.keywords);
    setCats(applied.cats);
    setExcludeCats(applied.excludeCats);
    setColors(applied.colors);
    setExcludeColors(applied.excludeColors);
  }

  const [artifacts, setArtifacts] = useState<Artifact[] | null>(null);
  const [loadFailed, setLoadFailed] = useState(false);
  useEffect(() => {
    let alive = true;
    loadIndex()
      .then((a) => alive && setArtifacts(a))
      .catch((err) => {
        console.error("Search index failed", err);
        if (alive) setLoadFailed(true);
      });
    return () => {
      alive = false;
    };
  }, []);

  // Filter + rank + page, same steps as searchArtifactsServer (MCP)
  const result: SearchPage = useMemo(() => {
    const f = shown.filters;
    if (!artifacts) {
      return { items: [], total: 0, page: shown.page, totalPages: 0, pageSize: SEARCH_PAGE_SIZE };
    }
    const filtered = getFilteredArtifacts(
      f.query,
      f.cats,
      artifacts,
      locale,
      f.colors,
      f.excludeCats,
      f.excludeColors,
      f.keywords,
    );
    const totalPages = Math.ceil(filtered.length / SEARCH_PAGE_SIZE);
    const page = totalPages > 0 ? Math.min(Math.max(1, shown.page), totalPages) : 1;
    const start = (page - 1) * SEARCH_PAGE_SIZE;
    return {
      items: filtered.slice(start, start + SEARCH_PAGE_SIZE),
      total: filtered.length,
      page,
      totalPages,
      pageSize: SEARCH_PAGE_SIZE,
    };
  }, [artifacts, shown, locale]);
  const isPending = (!artifacts && !loadFailed) || resultKey !== urlKey;

  // Hide / Show search panel
  const [showFilters, setShowFilters] = useState(true);

  // Helper để đồng bộ URL tìm kiếm (useSearchParams theo dõi replaceState)
  const syncUrl = useCallback(
    (f: FilterSet, p: number = 1) => {
      const params = filterSetToParams(f, p);
      window.history.replaceState(null, "", `/${locale}/search${params ? `?${params}` : ""}`);
    },
    [locale],
  );

  // Toggle category mode: none -> include -> exclude -> none -> include
  function handleToggleCategory(id: number) {
    if (cats.includes(id)) {
      // include -> exclude
      setCats((prev) => prev.filter((c) => c !== id));
      setExcludeCats((prev) => [...prev.filter((c) => c !== id), id]);
    } else if (excludeCats.includes(id)) {
      // exclude -> none
      setExcludeCats((prev) => prev.filter((c) => c !== id));
    } else {
      // none -> include
      setCats((prev) => [...prev.filter((c) => c !== id), id]);
    }
  }

  // Toggle color mode: none -> include -> exclude -> none -> include
  function handleToggleColor(
    hex: string,
    forceMode?: "include" | "exclude" | "none",
  ) {
    const normalized = hex.toLowerCase();
    const isIncluded = colors.some((c) => c.toLowerCase() === normalized);
    const isExcluded = excludeColors.some((c) => c.toLowerCase() === normalized);

    if (forceMode === "include") {
      setExcludeColors((prev) =>
        prev.filter((c) => c.toLowerCase() !== normalized),
      );
      if (!isIncluded) {
        setColors((prev) => [
          ...prev.filter((c) => c.toLowerCase() !== normalized),
          hex,
        ]);
      }
      return;
    }

    if (isIncluded) {
      // include -> exclude
      setColors((prev) => prev.filter((c) => c.toLowerCase() !== normalized));
      setExcludeColors((prev) => [
        ...prev.filter((c) => c.toLowerCase() !== normalized),
        hex,
      ]);
    } else if (isExcluded) {
      // exclude -> none
      setExcludeColors((prev) =>
        prev.filter((c) => c.toLowerCase() !== normalized),
      );
    } else {
      // none -> include
      setColors((prev) => [
        ...prev.filter((c) => c.toLowerCase() !== normalized),
        hex,
      ]);
    }
  }

  function handleClearColors() {
    setColors([]);
    setExcludeColors([]);
  }

  // Reset filters (áp dụng ngay để trả về trạng thái ban đầu)
  function handleResetFilters() {
    setQuery("");
    setKeywords([]);
    setCats([]);
    setExcludeCats([]);
    setColors([]);
    setExcludeColors([]);
    syncUrl(EMPTY, 1);
  }

  // Tìm kiếm CHỈ chạy khi nhấn Enter trong ô tìm kiếm hoặc bấm nút tìm kiếm
  // (icon bên phải ô tìm kiếm / nút ở cuối bộ lọc). Không có debounce, không tự lọc.
  function handleSearchSubmit() {
    const q = query.trim();
    setQuery(q);
    syncUrl({ query: q, keywords, cats, excludeCats, colors, excludeColors }, 1);
  }

  // Phân trang dùng bộ lọc ĐÃ ÁP DỤNG, không dùng các lựa chọn chưa bấm tìm kiếm
  const handlePageChange = useCallback(
    (newPage: number) => {
      syncUrl(applied, newPage);
    },
    [applied, syncUrl],
  );

  return (
    <div className="w-full flex-shrink-0">
      <div className="bg-white dark:bg-stone-900 p-6 border border-stone-200 dark:border-stone-800 transition-colors duration-300">
        {/* Header */}
        <SearchPanelHeader
          locale={locale as Locale}
          dict={dict}
          showFilters={showFilters}
          setShowFilters={setShowFilters}
          onResetFilters={handleResetFilters}
        />

        {/* Animated Filter Body */}
        <AnimatePresence initial={false}>
          {showFilters && (
            <motion.div
              initial={{ height: 0, opacity: 0 }}
              animate={{ height: "auto", opacity: 1 }}
              exit={{ height: 0, opacity: 0 }}
              transition={{ duration: 0.35, ease: [0.16, 1, 0.3, 1] }}
              className="overflow-hidden"
            >
              <SearchBody
                locale={locale as Locale}
                dict={dict}
                query={query}
                setQuery={setQuery}
                keywords={keywords}
                onRemoveKeyword={(k) => setKeywords((prev) => prev.filter((x) => x !== k))}
                cats={cats}
                excludeCats={excludeCats}
                onToggleCategory={handleToggleCategory}
                colors={colors}
                excludeColors={excludeColors}
                onToggleColor={handleToggleColor}
                onClearColors={handleClearColors}
                handleSearchSubmit={handleSearchSubmit}
              />
            </motion.div>
          )}
        </AnimatePresence>
      </div>
      {loadFailed && (
        <p role="alert" className="mt-6 text-sm text-viet-red font-medium">
          {dict.search_load_failed}
        </p>
      )}
      <SearchResult
        locale={locale}
        dict={dict}
        result={result}
        isPending={isPending}
        currentPage={currentPage}
        onPageChange={handlePageChange}
      />
    </div>
  );
}
