import { useMemo, useSyncExternalStore } from "react";
import { siteHref } from "../paths";

// Set by site/build.tsx before rendering each page, so the HTML matches the browser
let serverPath = "/";
export function __setServerPath(path: string) {
  serverPath = path;
}

export function usePathname(): string {
  return typeof window === "undefined" ? serverPath : window.location.pathname;
}

export function useRouter() {
  return {
    push: (href: string) => window.location.assign(siteHref(href)),
    replace: (href: string) => window.location.replace(siteHref(href)),
    back: () => window.history.back(),
    forward: () => window.history.forward(),
    refresh: () => window.location.reload(),
    prefetch: () => {},
  };
}

// useSearchParams must follow history.replaceState (Search rewrites the URL
// that way), which fires no event: patch it once to announce URL changes.
const URL_EVENT = "site:urlchange";
if (typeof window !== "undefined") {
  for (const name of ["pushState", "replaceState"] as const) {
    const original = window.history[name].bind(window.history);
    window.history[name] = (...args: Parameters<History["pushState"]>) => {
      original(...args);
      window.dispatchEvent(new Event(URL_EVENT));
    };
  }
}

function subscribe(onChange: () => void) {
  window.addEventListener(URL_EVENT, onChange);
  window.addEventListener("popstate", onChange);
  return () => {
    window.removeEventListener(URL_EVENT, onChange);
    window.removeEventListener("popstate", onChange);
  };
}

export function useSearchParams(): URLSearchParams {
  // "" on the server and during hydration, the real query string right after
  const search = useSyncExternalStore(subscribe, () => window.location.search, () => "");
  return useMemo(() => new URLSearchParams(search), [search]);
}

export function notFound(): never {
  throw new Error("notFound() is not available on the static site");
}

export function redirect(href: string): never {
  throw new Error(`redirect(${href}) is not available on the static site`);
}
