import {
  FanpageIcon,
  MuseumIcon,
  GroupIcon,
  ResIcon,
  BookIcon,
  refFanpages,
  museums,
  refGroups,
  refRes,
  refBooks,
} from "@/app/[locale]/references/refs";
import ReferenceSection from "@/app/[locale]/references/ReferenceSection";
import { PageTitle, dict } from "./common";

/** app/[locale]/references/page.tsx */
export default function References() {
  return (
    <div className="max-w-5xl mx-auto px-4 py-16 min-h-[calc(100vh-5rem)]">
      <div className="flex flex-col items-center mb-16 text-center">
        <PageTitle crumb={dict.nav_references} title={dict.nav_references} />
      </div>
      <div className="relative">
        <ReferenceSection label={<FanpageIcon />} refs={refFanpages} />
        <ReferenceSection label={<MuseumIcon />} refs={museums} />
        <ReferenceSection label={<GroupIcon />} refs={refGroups} />
        <ReferenceSection label={<ResIcon />} refs={refRes} />
        <ReferenceSection label={<BookIcon />} refs={refBooks} />
      </div>
    </div>
  );
}
