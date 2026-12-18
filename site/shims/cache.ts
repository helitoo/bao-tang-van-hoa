/** next/cache for the build: one build = one snapshot, so memoize by arguments. */
export function unstable_cache<A extends unknown[], R>(fn: (...args: A) => Promise<R>) {
  const memo = new Map<string, Promise<R>>();
  return (...args: A): Promise<R> => {
    const key = JSON.stringify(args);
    let hit = memo.get(key);
    if (!hit) {
      hit = fn(...args);
      hit.catch(() => memo.delete(key));
      memo.set(key, hit);
    }
    return hit;
  };
}

export function revalidateTag() {}
export function revalidatePath() {}
