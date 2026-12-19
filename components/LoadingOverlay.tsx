"use client";

import type { ReactNode } from "react";
import { motion } from "framer-motion";

/** Dims the page with a spinner while something the visitor (or an admin, see AdminGate) started is running. */
export default function LoadingOverlay({ label, children }: { label: string; children?: ReactNode }) {
  return (
    <motion.div
      role="status"
      aria-live="polite"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      transition={{ duration: 0.15 }}
      className="fixed inset-0 z-[70] flex items-center justify-center bg-black/30 backdrop-blur-sm cursor-wait"
    >
      <motion.span
        animate={{ rotate: 360 }}
        transition={{ duration: 0.8, repeat: Infinity, ease: "linear" }}
        className="flex h-14 w-14 items-center justify-center rounded-full bg-viet-red text-white"
      >
        <span className="sr-only">{label}</span>
        {children ?? (
          <span className="size-7 rounded-full border-[3px] border-white/40 border-t-white" aria-hidden="true" />
        )}
      </motion.span>
    </motion.div>
  );
}
