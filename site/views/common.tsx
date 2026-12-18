import Link from "next/link";
import vi from "@/lib/messages/vi.json";
import { ThemeProvider } from "@/contexts/theme";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import RandomArtifactButton from "@/components/RandomArtifactButton";
import HolidayToast from "@/components/HolidayToast";

// The static site is Vietnamese only (components still take locale + dict)
export const dict: Record<string, string> = vi;
export const locale = "vi" as const;
export const SITE = process.env.NEXT_PUBLIC_SITE_URL || "https://btvh.vercel.app";

/** Everything around the page, as in app/[locale]/layout.tsx (no NavigationOverlay: each page is a full load). */
export function Shell({ children }: { children: React.ReactNode }) {
  return (
    <ThemeProvider>
      <HolidayToast locale={locale} />
      <Navbar locale={locale} dict={dict} />
      {children}
      <RandomArtifactButton locale={locale} />
      <Footer dict={dict} />
    </ThemeProvider>
  );
}

export function JsonLd({ data }: { data: unknown }) {
  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: JSON.stringify(data).replace(/</g, "\\u003c") }}
    />
  );
}

/** Breadcrumb + big title used by most single pages. */
export function PageTitle({ crumb, title }: { crumb: string; title: string }) {
  return (
    <>
      <nav className="flex items-center space-x-2 text-[10px] font-extrabold uppercase tracking-widest text-stone-400 mb-4">
        <Link href="/" className="hover:text-viet-red transition-colors">
          {dict.nav_home}
        </Link>
        <span>/</span>
        <span className="text-viet-red">{crumb}</span>
      </nav>
      <h1 className="text-4xl md:text-6xl font-extrabold text-stone-900 dark:text-stone-100 uppercase tracking-tight mb-4">
        {title}
      </h1>
      <div className="h-1 w-24 bg-viet-red shadow-lg mb-6"></div>
    </>
  );
}

export const breadcrumbLd = (items: [string, string][]) => ({
  "@context": "https://schema.org",
  "@type": "BreadcrumbList",
  itemListElement: items.map(([name, path], i) => ({
    "@type": "ListItem",
    position: i + 1,
    name,
    item: `${SITE}${path}`,
  })),
});
