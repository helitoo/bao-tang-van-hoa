"use client";

import { useEffect, useState } from "react";
import { usePathname, useSearchParams } from "next/navigation";
import LoadingOverlay from "@/components/LoadingOverlay";

const START_EVENT = "hac:navigation-start";
// Navigation failed or was cancelled: never leave the page dimmed for good
const MAX_SHOWN_MS = 10_000;

const normalize = (path: string) => path.replace(/\/+$/, "") || "/";

/** For router.push callers: dims the page until the new URL is on screen. */
export function showNavigationOverlay() {
  window.dispatchEvent(new Event(START_EVENT));
}

/** Link clicks to another page of the site: in-site navigation can take a while (ISR miss). */
function leadsToOtherPage(e: MouseEvent): boolean {
  if (e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return false;
  const a = (e.target as Element | null)?.closest?.("a[href]") as HTMLAnchorElement | null;
  if (!a || a.hasAttribute("download") || (a.target && a.target !== "_self")) return false;
  const to = new URL(a.href, location.href);
  if (to.origin !== location.origin || to.pathname.startsWith("/api/")) return false;
  // Same page (hash link, current page): nothing loads
  return normalize(to.pathname) !== normalize(location.pathname) || to.search !== location.search;
}

export default function NavigationOverlay({ label }: { label: string }) {
  const url = `${normalize(usePathname())}?${useSearchParams().toString()}`;
  const [busy, setBusy] = useState(false);

  // The URL changed: the new page is rendered
  const [shownUrl, setShownUrl] = useState(url);
  if (shownUrl !== url) {
    setShownUrl(url);
    setBusy(false);
  }

  useEffect(() => {
    const onClick = (e: MouseEvent) => leadsToOtherPage(e) && setBusy(true);
    const onStart = () => setBusy(true);
    document.addEventListener("click", onClick);
    window.addEventListener(START_EVENT, onStart);
    return () => {
      document.removeEventListener("click", onClick);
      window.removeEventListener(START_EVENT, onStart);
    };
  }, []);

  useEffect(() => {
    if (!busy) return;
    const t = setTimeout(() => setBusy(false), MAX_SHOWN_MS);
    return () => clearTimeout(t);
  }, [busy]);

  return busy ? <LoadingOverlay label={label} /> : null;
}
