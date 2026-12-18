import type { CollectionSummary } from "@/contexts/artifact";
import CollectionClient from "@/app/[locale]/collection/CollectionClient";
import { JsonLd, PageTitle, SITE, breadcrumbLd, dict, locale } from "./common";

export type CollectionsProps = { collections: CollectionSummary[] };

/** app/[locale]/collection/page.tsx */
export default function Collections({ collections }: CollectionsProps) {
  const name = dict.nav_collection || "Bộ sưu tập";
  return (
    <>
      <JsonLd data={breadcrumbLd([[dict.nav_home, ""], [name, "/collection"]])} />
      <JsonLd
        data={{
          "@context": "https://schema.org",
          "@type": "CollectionPage",
          name: `${name} | ${dict.museum_name}`,
          description: "Danh sách các bộ sưu tập di sản và hiện vật văn hóa Việt Nam.",
          url: `${SITE}/collection`,
          mainEntity: {
            "@type": "ItemList",
            numberOfItems: collections.length,
            itemListElement: collections.map((col, index) => ({
              "@type": "ListItem",
              position: index + 1,
              url: `${SITE}/collection/${col.id}`,
              name: col.name,
            })),
          },
        }}
      />
      <div className="max-w-7xl mx-auto px-4 py-16 min-h-[calc(100vh-5rem)]">
        <div className="flex flex-col items-center mb-10 text-center">
          <PageTitle crumb={name} title={name} />
          <p className="text-stone-600 dark:text-stone-300 text-sm max-w-2xl leading-relaxed text-justify md:text-center">
            {dict.collection_desc}
          </p>
        </div>
        <CollectionClient initialCollections={collections} locale={locale} dict={dict} />
      </div>
    </>
  );
}
