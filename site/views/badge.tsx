import BadgePage from "@/app/[locale]/badge/BadgePage";
import { PageTitle, dict } from "./common";

/** app/[locale]/badge/page.tsx */
export default function Badge() {
  return (
    <div className="max-w-5xl mx-auto px-4 py-16 min-h-[calc(100vh-5rem)]">
      <div className="flex flex-col items-center mb-16 text-center">
        <PageTitle crumb={dict.nav_badge} title={dict.nav_badge} />
        <div className="relative">
          <img
            src="/badge/badge-bg.png"
            alt="Badge Background"
            className="mx-auto w-full md:w-2/3 h-auto"
            draggable={false}
          />
          <p className="text-justify">{dict.badge_desc}</p>
          <BadgePage dict={dict} />
        </div>
      </div>
    </div>
  );
}
