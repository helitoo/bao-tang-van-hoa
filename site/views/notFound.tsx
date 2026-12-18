import Link from "next/link";
import { dict } from "./common";

/** 404.html: Cloudflare Pages serves it for any missing path. */
export default function NotFound() {
  return (
    <div className="max-w-3xl mx-auto px-4 py-32 min-h-[calc(100vh-5rem)] flex flex-col items-center text-center gap-6">
      <h1 className="text-6xl font-extrabold text-viet-red">404</h1>
      <p className="text-stone-600 dark:text-stone-300">Không tìm thấy trang này.</p>
      <Link
        href="/"
        className="btn inline-block bg-viet-red text-white px-8 py-3 rounded-sm text-xs font-bold uppercase tracking-widest"
      >
        {dict.nav_home}
      </Link>
    </div>
  );
}
