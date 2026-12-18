import Link from "next/link";
import type { CollectionWithArtifacts } from "@/contexts/artifact";
import ArtifactCard from "@/components/ArtifactCard";
import { JsonLd, SITE, breadcrumbLd, dict, locale } from "./common";

// Cards per HTML page: keeps a big collection's page small (6-column grid)
export const COLLECTION_PAGE_SIZE = 120;

/** One page of a collection: `collection.artifacts` holds only this page's cards. */
export type CollectionProps = {
  collection: CollectionWithArtifacts;
  total: number;
  page: number;
  pages: number;
};

export const collectionPath = (id: string, page: number) =>
  page > 1 ? `/collection/${id}/${page}` : `/collection/${id}`;

/** app/[locale]/collection/[cid]/page.tsx */
export default function Collection({ collection, total, page, pages }: CollectionProps) {
  const path = collectionPath(collection.id, page);
  return (
    <>
      <JsonLd
        data={breadcrumbLd([
          [dict.nav_home, ""],
          [dict.nav_collection, "/collection"],
          [collection.name, path],
        ])}
      />
      <JsonLd
        data={{
          "@context": "https://schema.org",
          "@type": "CollectionPage",
          name: collection.name,
          description: collection.description || `Bộ sưu tập ${collection.name}`,
          url: `${SITE}${path}`,
          mainEntity: {
            "@type": "ItemList",
            numberOfItems: total,
            itemListElement: collection.artifacts.map((a, index) => ({
              "@type": "ListItem",
              position: (page - 1) * COLLECTION_PAGE_SIZE + index + 1,
              url: `${SITE}/artifact/${a.id}`,
              name: a.name,
            })),
          },
        }}
      />

      <div className="max-w-7xl mx-auto px-4 py-16 min-h-[calc(100vh-5rem)]">
        <div className="flex flex-col items-center mb-10 text-center">
          <nav className="flex items-center space-x-2 text-[10px] font-extrabold uppercase tracking-widest text-stone-400 mb-4">
            <Link href="/" className="hover:text-viet-red transition-colors">
              {dict.nav_home}
            </Link>
            <span>/</span>
            <Link href="/collection" className="hover:text-viet-red transition-colors">
              {dict.nav_collection}
            </Link>
            <span>/</span>
            <span className="text-viet-red truncate max-w-[200px] sm:max-w-xs md:max-w-md">
              {collection.name}
            </span>
          </nav>

          <h1 className="text-3xl md:text-5xl font-extrabold text-stone-900 dark:text-stone-100 tracking-tight mb-4 max-w-4xl">
            {collection.name}
          </h1>
          <div className="h-1 w-24 bg-viet-red shadow-lg mb-6"></div>

          <div className="flex items-center gap-2 mb-4">
            <span className="inline-flex items-center gap-1.5 text-xs font-bold text-white bg-viet-red px-3 py-1 rounded-full shadow-xs">
              <svg
                xmlns="http://www.w3.org/2000/svg"
                width="13"
                height="13"
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                strokeWidth="2.5"
                strokeLinecap="round"
                strokeLinejoin="round"
              >
                <path d="M12.65 7.65a2 2 0 0 1 2.629-1.046l5.51 2.374a2 2 0 0 1 1.046 2.628l-3.957 9.184a2 2 0 0 1-2.628 1.046l-5.51-2.374a2 2 0 0 1-1.046-2.628z" />
                <path d="M18 7.777V4a2 2 0 0 0-2-2h-6a2 2 0 0 0-2 2v10a2 2 0 0 0 1.137 1.805" />
                <path d="m8 4.389-4.364.809a2 2 0 0 0-1.602 2.33l1.822 9.833a2 2 0 0 0 2.331 1.602l2.542-.47" />
              </svg>
              <span>
                {total} {dict.artifacts}
              </span>
            </span>
          </div>

          {collection.description && (
            <p className="text-stone-600 dark:text-stone-300 text-sm max-w-3xl leading-relaxed whitespace-pre-line text-justify md:text-center mt-2">
              {collection.description}
            </p>
          )}
        </div>

        <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 xl:grid-cols-6 gap-4 md:gap-6">
          {collection.artifacts.map((artifact) => (
            <div key={artifact.id} className="h-full">
              <ArtifactCard item={artifact} locale={locale} />
            </div>
          ))}
        </div>

        {pages > 1 && (
          <nav aria-label="Trang" className="flex flex-wrap justify-center gap-2 mt-10">
            {Array.from({ length: pages }, (_, i) => i + 1).map((p) =>
              p === page ? (
                <span key={p} aria-current="page" className="px-3 py-1.5 text-xs font-bold bg-viet-red text-white rounded-sm">
                  {p}
                </span>
              ) : (
                <Link
                  key={p}
                  href={collectionPath(collection.id, p)}
                  className="px-3 py-1.5 text-xs font-bold border border-stone-300 dark:border-stone-700 rounded-sm hover:text-viet-red"
                >
                  {p}
                </Link>
              ),
            )}
          </nav>
        )}
      </div>
    </>
  );
}
