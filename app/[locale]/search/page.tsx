import { Suspense } from "react";
import { getLangDict, Locale } from "@/lib/lang";
import Search from "@/app/[locale]/search/Search";

// Static per locale (ISR, see app/[locale]/layout.tsx). Filtering, ranking and
// paging run in the browser on /api/search-index (lib/clientIndex.ts), so a
// search costs no server function.
export default async function Page({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  const dict = await getLangDict(locale);

  return (
    <div className="max-w-7xl mx-auto px-4 py-8 lg:py-12 flex flex-col gap-8">
      {/* useSearchParams: the filters are read in the browser, the HTML stays static */}
      <Suspense fallback={<div className="skeleton h-96 w-full rounded" />}>
        <Search locale={locale as Locale} dict={dict} />
      </Suspense>
      <style>{`.custom-scrollbar::-webkit-scrollbar { width: 3px; } .custom-scrollbar::-webkit-scrollbar-thumb { background: #d6d3d1; border-radius: 2px; } .dark .custom-scrollbar::-webkit-scrollbar-thumb { background: #44403c; }`}</style>
    </div>
  );
}
