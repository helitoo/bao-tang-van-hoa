/** "/vi/artifact/1" -> "/artifact/1": the static site has no locale prefix. */
export function siteHref(href: string): string {
  if (!href.startsWith("/")) return href;
  const out = href.replace(/^\/vi(?=[/?#]|$)/, "").replace(/(.)\/(?=[?#]|$)/, "$1");
  return out.startsWith("/") ? out : `/${out}`;
}
