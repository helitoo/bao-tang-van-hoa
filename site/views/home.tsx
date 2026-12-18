import type { ArtifactSummary, CollectionSummary, HomeStats } from "@/contexts/artifact";
import HeroSection from "@/components/homepage/HeroSection";
import IntroductionSection from "@/components/homepage/IntroductionSection";
import Statistics from "@/components/homepage/Statistics";
import NewestCollections from "@/components/homepage/NewestCollections";
import NewestArtifacts from "@/components/homepage/NewestArtifacts";
import BadgeSection from "@/components/homepage/BadgeSection";
import McpSection from "@/components/homepage/McpSection";
import { dict, locale } from "./common";

export type HomeProps = {
  stats: HomeStats;
  newestCollections: CollectionSummary[];
  newestArtifacts: ArtifactSummary[];
};

/** app/[locale]/page.tsx */
export default function Home({ stats, newestCollections, newestArtifacts }: HomeProps) {
  return (
    <div className="space-y-16 pb-24 md:pb-32">
      <HeroSection locale={locale} dict={dict} />
      <IntroductionSection dict={dict} />
      <Statistics locale={locale} dict={dict} stats={stats} />
      <BadgeSection locale={locale} dict={dict} />
      <McpSection dict={dict} />
      <NewestCollections locale={locale} dict={dict} collections={newestCollections} />
      <NewestArtifacts locale={locale} dict={dict} artifacts={newestArtifacts} />
    </div>
  );
}
