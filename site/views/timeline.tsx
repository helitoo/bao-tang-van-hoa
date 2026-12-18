import Timeline from "@/app/[locale]/timeline/Timeline";
import { PageTitle, dict, locale } from "./common";

/** app/[locale]/timeline/page.tsx */
export default function TimelinePage() {
  return (
    <div className="max-w-7xl mx-auto px-4 py-8 min-h-[calc(100vh-5rem)] flex flex-col relative">
      <div className="text-center mb-6">
        <div className="flex flex-col items-center mb-16 text-center">
          <PageTitle crumb={dict.nav_timeline} title={dict.timeline_title} />
        </div>
      </div>
      <Timeline locale={locale} dict={dict} />
      <style>{`
        .always-show-scrollbar { overflow-x: scroll !important; }
        .custom-scrollbar-h::-webkit-scrollbar { height: 10px; }
        .custom-scrollbar-h::-webkit-scrollbar-track { background: #f1f1f1; border-radius: 5px; }
        .dark .custom-scrollbar-h::-webkit-scrollbar-track { background: #1c1917; }
        .custom-scrollbar-h::-webkit-scrollbar-thumb { background: #ab3b56; border-radius: 5px; border: 2px solid #f1f1f1; }
        .dark .custom-scrollbar-h::-webkit-scrollbar-thumb { border-color: #1c1917; }
        input[type=range]::-webkit-slider-thumb {
          -webkit-appearance: none; height: 14px; width: 14px; border-radius: 50%;
          background: #ab3b56; cursor: pointer; border: 2px solid white; box-shadow: 0 1px 3px rgba(0,0,0,0.2);
        }
      `}</style>
    </div>
  );
}
