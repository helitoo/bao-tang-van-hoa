import Link from "next/link";

import { getLangDict, Locale } from "@/lib/lang";
import Download from "@/app/[locale]/download/Download";
import {
  getHomeStatsServer,
  getLatestPublicDateServer,
} from "@/lib/serverArtifacts";

// Static per locale, regenerated with the data cache (see lib/serverArtifacts.ts)
export const revalidate = 604800;

export default async function Page({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  const [dict, latestPublicDate, stats] = await Promise.all([
    getLangDict(locale),
    getLatestPublicDateServer(),
    getHomeStatsServer(),
  ]);

  return (
    <div className="max-w-5xl mx-auto px-4 py-16 min-h-[calc(100vh-5rem)]">
      <div className="flex flex-col items-center mb-10 text-center">
        <nav className="flex items-center space-x-2 text-[10px] font-extrabold uppercase tracking-widest text-stone-400 mb-4">
          <Link
            href={`/${locale}/`}
            hrefLang={locale}
            className="hover:text-viet-red transition-colors"
          >
            {dict.nav_home}
          </Link>
          <span>/</span>
          <span className="text-viet-red">{dict.nav_download}</span>
        </nav>
        <h1 className="text-4xl md:text-6xl font-extrabold text-stone-900 dark:text-stone-100 uppercase tracking-tight mb-4">
          {dict.nav_download}
        </h1>
        <div className="h-1 w-24 bg-viet-red shadow-lg mb-6"></div>
        <p className="text-stone-600 dark:text-stone-300 text-sm max-w-2xl leading-relaxed text-justify md:text-center">
          {dict.download_desc}
        </p>
      </div>

      <Download
        dict={dict}
        locale={locale as Locale}
        latestPublicDate={latestPublicDate}
        totalArtifacts={stats.total}
      />
    </div>
  );
}
