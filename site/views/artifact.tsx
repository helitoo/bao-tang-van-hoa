import Link from "next/link";
import type { Artifact as ArtifactData, RelatedArtifacts } from "@/contexts/artifact";
import Artifact from "@/app/[locale]/artifact/[aid]/Artifact";
import { getSourceImgUrl } from "@/lib/imgProcessor";
import { getCategoryNames } from "@/lib/consts/categories";
import { JsonLd, SITE, breadcrumbLd, dict, locale } from "./common";

export type ArtifactProps = { artifact: ArtifactData; related: RelatedArtifacts };

/** app/[locale]/artifact/[aid]/page.tsx */
export default function ArtifactPage({ artifact, related }: ArtifactProps) {
  const sourceUrls = [...(artifact.sources || []), ...(artifact.supporting_images || [])].filter(
    (s) => s.startsWith("http://") || s.startsWith("https://"),
  );
  const primarySourceUrl = artifact.source_url || sourceUrls[0];
  const artworkSchema = {
    "@context": "https://schema.org",
    "@type": "VisualArtwork",
    name: artifact.name,
    url: `${SITE}/artifact/${artifact.id}`,
    description: artifact.description || artifact.short_description,
    image: getSourceImgUrl(artifact.main_image, 1200),
    dateCreated: artifact.artifact_date,
    creator: { "@type": "Person", name: artifact.author || "Khuyết danh" },
    contentLocation: { "@type": "Place", name: artifact.location || "Việt Nam" },
    genre: getCategoryNames(artifact.categories || [], locale),
    inLanguage: locale,
    ...(primarySourceUrl ? { isBasedOn: primarySourceUrl } : {}),
    ...(sourceUrls.length > 0 ? { sameAs: sourceUrls } : {}),
  };

  return (
    <div className="min-h-screen bg-stone-50 dark:bg-stone-900 transition-colors duration-300">
      <div className="max-w-7xl mx-auto px-4 py-8">
        <nav
          aria-label="Breadcrumb"
          className="flex items-center space-x-2 text-[10px] font-extrabold uppercase tracking-widest text-stone-500 mb-6"
        >
          <Link href="/" className="hover:text-viet-red transition-colors">
            {dict.nav_home}
          </Link>
          <span>/</span>
          <Link href="/search" className="hover:text-viet-red transition-colors">
            {dict.nav_search}
          </Link>
          <span>/</span>
          <span className="text-viet-red truncate max-w-xs sm:max-w-md">{artifact.name}</span>
        </nav>

        <Artifact
          locale={locale}
          dict={dict}
          aid={artifact.id}
          initialArtifact={artifact}
          related={related}
        />

        <JsonLd
          data={breadcrumbLd([
            [dict.nav_home, ""],
            [dict.nav_search, "/search"],
            [artifact.name, `/artifact/${artifact.id}`],
          ])}
        />
        <JsonLd data={artworkSchema} />
      </div>
    </div>
  );
}
