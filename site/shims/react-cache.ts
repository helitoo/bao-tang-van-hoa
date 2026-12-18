// React's cache() only memoizes inside React Server Components. For the build,
// lib/serverArtifacts.ts gets this one: same data for the whole run.
export function cache<A extends unknown[], R>(fn: (...args: A) => R) {
  const memo = new Map<string, R>();
  return (...args: A): R => {
    const key = JSON.stringify(args);
    if (!memo.has(key)) memo.set(key, fn(...args));
    return memo.get(key)!;
  };
}
