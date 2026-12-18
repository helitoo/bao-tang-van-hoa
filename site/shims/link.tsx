import type { AnchorHTMLAttributes } from "react";
import { siteHref } from "../paths";

type Props = Omit<AnchorHTMLAttributes<HTMLAnchorElement>, "href"> & {
  href: string | { pathname?: string | null };
  prefetch?: boolean | null;
  replace?: boolean;
  scroll?: boolean;
};

/** next/link for the static site: a plain link, every page is its own HTML file. */
export default function Link({ href, prefetch, replace, scroll, ...rest }: Props) {
  void prefetch;
  void replace;
  void scroll;
  const h = typeof href === "string" ? href : href.pathname || "/";
  return <a href={siteHref(h)} {...rest} />;
}
