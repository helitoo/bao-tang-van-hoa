import { useEffect, useState } from "react";
import type { MapArtifact } from "@/contexts/artifact";
import MapPageClient from "@/app/[locale]/map/MapPageClient";
import { dict, locale } from "./common";

/** app/[locale]/map/page.tsx: the markers are a separate file (/data/map.json), not in the HTML. */
export default function MapPage() {
  const [artifacts, setArtifacts] = useState<MapArtifact[] | null>(null);
  useEffect(() => {
    fetch("/data/map.json")
      .then((r) => (r.ok ? r.json() : []))
      .then(setArtifacts)
      .catch(() => setArtifacts([]));
  }, []);
  if (!artifacts) {
    return (
      <div className="w-full h-[calc(100vh-4rem)] flex items-center justify-center bg-stone-100 dark:bg-stone-900">
        <div className="w-10 h-10 border-4 border-viet-red border-t-transparent rounded-full animate-spin"></div>
      </div>
    );
  }
  return <MapPageClient locale={locale} dict={dict} artifacts={artifacts} />;
}
