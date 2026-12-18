/**
 * Sliding-window rate limits kept in memory. They are per server instance
 * (Vercel may run several): good enough to stop casual abuse, not a quota.
 */

export const MINUTE = 60_000;
export const DAY = 24 * 60 * MINUTE;

export type Limit = { windowMs: number; max: number };

const MAX_KEYS = 5000;

export function createRateLimiter(perKey: Limit[], global: Limit[] = []) {
  const longest = Math.max(...perKey.map((l) => l.windowMs), 0);
  const longestGlobal = Math.max(...global.map((l) => l.windowMs), 0);
  const hits = new Map<string, number[]>();
  let globalHits: number[] = [];

  /** Counts one hit for `key`; returns false (and counts nothing) when over a limit. */
  return function take(key: string): boolean {
    const now = Date.now();
    const mine = (hits.get(key) || []).filter((t) => now - t < longest);
    globalHits = globalHits.filter((t) => now - t < longestGlobal);
    const over = (list: number[], limits: Limit[]) =>
      limits.some((l) => list.filter((t) => now - t < l.windowMs).length >= l.max);
    if (over(mine, perKey) || over(globalHits, global)) return false;
    mine.push(now);
    hits.set(key, mine);
    if (global.length > 0) globalHits.push(now);
    if (hits.size > MAX_KEYS) hits.delete(hits.keys().next().value!);
    return true;
  };
}

/** Client IP behind Vercel's proxy. */
export function clientIp(headers: Headers): string {
  return (
    headers.get("x-real-ip") ||
    headers.get("x-forwarded-for")?.split(",")[0]?.trim() ||
    "unknown"
  );
}

/**
 * Fixed-window counter (e.g. per day): one number per key instead of a list
 * of timestamps, so long windows stay cheap in memory.
 */
export function createWindowCounter(windowMs: number, max: number) {
  let windowStart = Date.now();
  const counts = new Map<string, number>();
  return function take(key: string): boolean {
    const now = Date.now();
    if (now - windowStart >= windowMs) {
      windowStart = now;
      counts.clear();
    }
    const n = counts.get(key) || 0;
    if (n >= max) return false;
    counts.set(key, n + 1);
    if (counts.size > MAX_KEYS) counts.delete(counts.keys().next().value!);
    return true;
  };
}
