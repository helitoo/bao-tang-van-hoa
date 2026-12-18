import Supporting from "@/app/[locale]/supporting/Supporting";
import { PageTitle, dict, locale } from "./common";

/** app/[locale]/supporting/page.tsx (the form posts to /api/contribute on Vercel) */
export default function SupportingPage() {
  return (
    <div className="max-w-3xl mx-auto px-4 py-16 min-h-[calc(100vh-5rem)]">
      <div className="flex flex-col items-center mb-10 text-center">
        <PageTitle crumb={dict.nav_contribute} title={dict.contribute_title} />
        <p className="text-stone-600 dark:text-stone-300 text-sm max-w-2xl leading-relaxed text-justify md:text-center">
          {dict.contribute_desc}
        </p>
      </div>
      <Supporting dict={dict} locale={locale} />
    </div>
  );
}
