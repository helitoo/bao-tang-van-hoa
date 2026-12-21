import type { Artifact, RelatedArtifacts } from "@/contexts/artifact";
import { toArtifactSummary } from "@/lib/serverArtifacts";
import similarityScore from "@/lib/fuzzySearching";

const RELATED_LIMIT = 12;
const SHORTLIST = 30;

/**
 * Same result as getRelatedArtifactsServer (lib/serverArtifacts.ts) for every
 * artifact at once. That function scans and sorts the whole list per artifact
 * (N² log N for a build); this one indexes artifacts by category, date and
 * collection first, so each artifact only touches the ones it shares
 * something with. `artifacts` must be in the order fetchArtifactsServer
 * returns (id desc): ties are broken by that order, as the stable sorts there.
 */
export function relatedForAll(
  artifacts: Artifact[],
  collectionName: Map<string, string>,
): Map<string, RelatedArtifacts> {
  const n = artifacts.length;
  const collator = new Intl.Collator("vi");
  const byCat = new Map<number, number[]>();
  const byDate = new Map<string, number[]>();
  const byCol = new Map<string, number[]>();
  const push = <K,>(m: Map<K, number[]>, k: K, i: number) => {
    const list = m.get(k);
    if (list) list.push(i);
    else m.set(k, [i]);
  };
  artifacts.forEach((a, i) => {
    for (const c of new Set(a.categories)) push(byCat, c, i);
    if (a.original_date) push(byDate, a.original_date, i);
    for (const c of new Set(a.collections || [])) push(byCol, c, i);
  });

  // Each collection sorted once, A-Z (ties: list order, as a stable sort)
  const byName = (x: number, y: number) =>
    collator.compare(artifacts[x].name, artifacts[y].name) || x - y;
  for (const list of byCol.values()) list.sort(byName);

  const score = new Int32Array(n);
  const excluded = new Uint8Array(n);
  const result = new Map<string, RelatedArtifacts>();

  artifacts.forEach((target, t) => {
    // Rule: artifacts in the same collection(s), A-Z
    const myCols = new Set(target.collections || []);
    const collectionNames: Record<string, string> = {};
    const same: number[] = [];
    let sameTop: number[] = [];
    for (const c of myCols) {
      const name = collectionName.get(c);
      if (name !== undefined) collectionNames[c] = name;
      const list = byCol.get(c) || [];
      for (const i of list) {
        if (i !== t && !excluded[i]) {
          excluded[i] = 1;
          same.push(i);
        }
      }
      // The first 12 of the union are among the first 13 of each sorted list
      sameTop = sameTop.concat(list.slice(0, RELATED_LIMIT + 1).filter((i) => i !== t));
    }
    sameTop = [...new Set(sameTop)].sort(byName).slice(0, RELATED_LIMIT);
    excluded[t] = 1;

    // Shortlist: 2 per shared category + 1 for the same date, highest first
    const touched: number[] = [];
    const add = (list: number[] | undefined, w: number) => {
      for (const i of list || []) {
        if (excluded[i]) continue;
        if (score[i] === 0) touched.push(i);
        score[i] += w;
      }
    };
    for (const c of new Set(target.categories)) add(byCat.get(c), 2);
    if (target.original_date) add(byDate.get(target.original_date), 1);

    let shortlist: number[];
    if (touched.length <= SHORTLIST) {
      shortlist = touched.sort((x, y) => score[y] - score[x] || x - y);
    } else {
      // Lowest score that still makes the top 30, then sort only those
      const hist = new Map<number, number>();
      for (const i of touched) hist.set(score[i], (hist.get(score[i]) || 0) + 1);
      let kept = 0;
      let threshold = 0;
      for (const s of [...hist.keys()].sort((x, y) => y - x)) {
        kept += hist.get(s)!;
        threshold = s;
        if (kept >= SHORTLIST) break;
      }
      shortlist = touched
        .filter((i) => score[i] >= threshold)
        .sort((x, y) => score[y] - score[x] || x - y)
        .slice(0, SHORTLIST);
    }
    // Fewer than 30 share anything: the rest are the first others, in list order
    for (let i = 0; shortlist.length < SHORTLIST && i < n; i++) {
      if (!excluded[i] && score[i] === 0) shortlist.push(i);
    }

    for (const i of touched) score[i] = 0;
    for (const i of same) excluded[i] = 0;
    excluded[t] = 0;

    const targetText = `${target.name} ${target.short_description || ""}`;
    const similar = shortlist
      .map((i) => ({
        i,
        s: similarityScore(
          targetText,
          `${artifacts[i].name} ${artifacts[i].short_description || ""}`,
        ),
      }))
      .sort((x, y) => y.s - x.s)
      .slice(0, RELATED_LIMIT)
      .map(({ i }) => toArtifactSummary(artifacts[i]));

    result.set(target.id, {
      collectionNames,
      sameCollection: sameTop.map((i) => toArtifactSummary(artifacts[i])),
      sameCollectionTotal: same.length,
      similar,
    });
  });
  return result;
}
