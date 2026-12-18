/**
 * build_concept_brief: everything an agent needs to write about a topic from
 * this archive (a story, a game, a video script, a lesson), with sources.
 *
 * The site calls no LLM. This only selects and quotes:
 *   1. artifacts: the search engine of the site (query, then OR keywords as a
 *      fallback), or one collection, optionally narrowed by categories;
 *   2. facts: sentences copied word for word from those artifacts'
 *      descriptions, the ones that mention the topic first, each tied to one
 *      artifact and its page link;
 *   3. references: items of the Library page (/references) the artifacts
 *      cite, plus items whose title or note mentions the topic;
 *   4. usage_rules: what the agent may and may not do with the material.
 *
 * Cost: one search over the cached list + string work on at most
 * MAX_BRIEF_ARTIFACTS descriptions. No Supabase query beyond the cached ones.
 */

import type { Artifact } from "@/contexts/artifact";
import type { Locale } from "@/lib/lang";
import { getCategoryNames } from "@/lib/consts/categories";
import { foldAccents } from "@/lib/search";
import { filterSetUrl, type FilterSet } from "@/lib/searchFilters";
import { REFERENCES, REFERENCE_BY_ID, type Reference } from "@/lib/references";
import {
  fetchArtifactsServer,
  fetchCollectionsServer,
  getCollectionByIdServer,
  searchArtifactsServer,
} from "@/lib/serverArtifacts";
import { artifactById, getSourceIndex } from "./sources";

export const MAX_BRIEF_ARTIFACTS = 12;
export const MAX_BRIEF_FACTS = 40;
const FACTS_PER_ARTIFACT = 4;
const MIN_SENTENCE = 25;
const MAX_SENTENCE = 400;
// Results of the OR-keyword fallback looked at before filtering
const FALLBACK_POOL = 60;

const STOPWORDS = new Set([
  "của", "và", "là", "các", "những", "một", "với", "cho", "trong", "tại", "ở", "thì", "mà",
  "này", "được", "bị", "từ", "đến", "về", "như", "thời", "người", "việt", "nam",
  "the", "of", "and", "an", "in", "on", "at", "to", "les", "des", "et", "la", "le", "du",
]);

/** What the brief is for. "video" adds the series format of the site's own videos. */
export const PURPOSES = ["story", "game", "video", "lesson", "design", "other"] as const;
export type Purpose = (typeof PURPOSES)[number];

/** Beat order of the short videos of Hàm Anh Các (series format set by the site owner). */
export const VIDEO_FORMAT = [
  "hook",
  "a strange but true rule or custom, taken from a fact",
  "a character caught by that rule",
  "escalation",
  "action",
  "twist",
  'ending + "Chuyện thật" (the true story): what is real, with artifact links, and which characters are fictional',
];

export type BriefInput = {
  topic: string;
  purpose: Purpose;
  collectionId: string;
  cats: number[];
  limit: number;
  maxFacts: number;
  locale: Locale;
};

export type BriefLinks = {
  artifactUrl: (locale: Locale, id: string) => string;
  collectionUrl: (locale: Locale, id: string) => string;
  referencesUrl: (locale: Locale) => string;
  sitePageUrl: (path: string) => string;
};

const fold = (s: string) => foldAccents(s.toLowerCase());

/** Content words of the topic, accent-folded, for ranking sentences. */
export function topicTerms(topic: string): string[] {
  const words = topic
    .normalize("NFC")
    .toLowerCase()
    .split(/[^\p{L}\p{N}]+/u)
    .filter((w) => w.length >= 2 && !STOPWORDS.has(w));
  return Array.from(new Set(words.map(fold)));
}

/** Sentences of a description, cut on . ! ? … and line breaks, trimmed. */
export function splitSentences(text: string): string[] {
  return text
    .replace(/\r/g, "")
    .split(/\n+|(?<=[.!?…])\s+(?=[\p{Lu}\d"“(])/u)
    .map((s) => s.replace(/\s+/g, " ").trim())
    .filter((s) => s.length >= MIN_SENTENCE && s.length <= MAX_SENTENCE);
}

function sentenceScore(sentence: string, terms: string[]): number {
  if (terms.length === 0) return 0;
  const f = ` ${fold(sentence)} `;
  let score = 0;
  for (const t of terms) if (f.includes(t)) score++;
  return score / terms.length;
}

function referenceMatchesTopic(item: Reference, terms: string[]): boolean {
  if (terms.length === 0) return false;
  const text = fold(`${item.title} ${item.title_vi || ""} ${item.description || ""}`);
  const hits = terms.filter((t) => text.includes(t)).length;
  return hits >= Math.min(2, terms.length);
}

async function pickArtifacts(input: BriefInput): Promise<{ ids: string[]; total: number; how: string; filters?: FilterSet }> {
  if (input.collectionId) {
    const col = await getCollectionByIdServer(input.collectionId);
    if (!col) return { ids: [], total: 0, how: "collection_not_found" };
    let items = col.artifacts;
    if (input.cats.length) items = items.filter((a) => input.cats.every((c) => (a.categories || []).includes(c)));
    // With a topic, artifacts naming it come first
    if (input.topic) {
      const terms = topicTerms(input.topic);
      items = [...items].sort(
        (x, y) =>
          sentenceScore(`${y.name} ${y.short_description}`, terms) - sentenceScore(`${x.name} ${x.short_description}`, terms),
      );
    }
    return { ids: items.slice(0, input.limit).map((a) => a.id), total: items.length, how: "collection" };
  }

  const base: FilterSet = { query: input.topic, keywords: [], cats: input.cats, excludeCats: [], colors: [], excludeColors: [] };
  let filters = base;
  let res = await searchArtifactsServer(filters, 1, input.locale, input.limit);
  let how = "query";
  // A long topic rarely has every word in one artifact: retry with OR keywords
  if (res.total === 0 && input.topic) {
    const words = input.topic
      .normalize("NFC")
      .split(/[\s,;/]+/)
      .filter((w) => w.length >= 2 && !STOPWORDS.has(w.toLowerCase()))
      .slice(0, 8);
    if (words.length > 0) {
      filters = { ...base, query: "", keywords: words };
      res = await searchArtifactsServer(filters, 1, input.locale, FALLBACK_POOL);
      how = "keywords_any";
      // ANY word is loose ("không" is everywhere): keep artifacts whose own
      // text holds at least half of the topic's words
      const terms = topicTerms(input.topic);
      const byId = artifactById(await fetchArtifactsServer());
      const kept = res.items.filter((x) => {
        const a = byId.get(x.id);
        return a && sentenceScore(`${a.name} ${a.short_description} ${a.description}`, terms) >= 0.5;
      });
      return { ids: kept.slice(0, input.limit).map((a) => a.id), total: kept.length, how, filters };
    }
  }
  return { ids: res.items.map((a) => a.id), total: res.total, how, filters };
}

export async function buildConceptBrief(input: BriefInput, links: BriefLinks) {
  const picked = await pickArtifacts(input);
  const all = await fetchArtifactsServer();
  const byId = artifactById(all);
  const artifacts = picked.ids.map((id) => byId.get(id)).filter((a): a is Artifact => !!a);
  const terms = topicTerms(input.topic);
  const index = getSourceIndex(all);

  // Facts: per artifact, sentences that mention the topic first, then the rest
  type Fact = { text: string; artifact_id: string; artifact_name: string; url: string; score: number; order: number };
  const facts: Fact[] = [];
  artifacts.forEach((a, rank) => {
    const sentences = splitSentences(`${a.short_description || ""}\n${a.description || ""}`);
    const seen = new Set<string>();
    sentences
      .map((text, i) => ({ text, i, score: sentenceScore(text, terms) }))
      .sort((x, y) => y.score - x.score || x.i - y.i)
      .filter(({ text }) => {
        const k = fold(text);
        if (seen.has(k)) return false;
        seen.add(k);
        return true;
      })
      .slice(0, FACTS_PER_ARTIFACT)
      .forEach(({ text, score, i }) =>
        facts.push({
          text,
          artifact_id: a.id,
          artifact_name: a.name,
          url: links.artifactUrl(input.locale, a.id),
          score,
          order: rank * 100 + i,
        }),
      );
  });
  // On-topic facts first, then artifact rank; keep the cap
  facts.sort((x, y) => y.score - x.score || x.order - y.order);
  const keptFacts = facts.slice(0, input.maxFacts).map(({ text, artifact_id, artifact_name, url }) => ({
    text,
    artifact_id,
    artifact_name,
    url,
  }));

  // References: what these artifacts cite, then what matches the topic
  const libIds = new Set<string>();
  for (const a of artifacts) for (const id of index.referencesByArtifact.get(a.id) || []) libIds.add(id);
  for (const item of REFERENCES) if (referenceMatchesTopic(item, terms)) libIds.add(item.id);
  const references = Array.from(libIds)
    .map((id) => REFERENCE_BY_ID.get(id)!)
    .map((x) => ({
      id: x.id,
      kind: x.kind,
      title: x.title,
      title_vi: x.title_vi,
      author: x.author,
      year: x.year,
      languages: x.languages,
      url: x.url,
      cited_by: artifacts.filter((a) => (index.referencesByArtifact.get(a.id) || []).includes(x.id)).map((a) => a.id),
    }));

  const collections = new Map<string, number>();
  for (const a of artifacts) for (const c of a.collections || []) collections.set(c, (collections.get(c) || 0) + 1);
  const collectionNames = new Map((await fetchCollectionsServer()).map((c) => [c.id, c.name]));

  const warnings: string[] = [];
  if (picked.how === "collection_not_found") warnings.push("Collection not found: call list_collections for ids.");
  if (artifacts.length === 0) warnings.push("The archive has no artifact for this topic yet. Do not invent one; tell the user.");
  else if (keptFacts.length < 3) warnings.push("Few facts: the archive is thin on this topic. Say so instead of filling gaps.");
  if (picked.how === "keywords_any") warnings.push("No artifact matched every word of the topic; these match ANY of its words, so check relevance before using each one.");

  return {
    topic: input.topic || undefined,
    purpose: input.purpose,
    video_format: input.purpose === "video" ? VIDEO_FORMAT : undefined,
    selection: picked.how,
    total_matches: picked.total,
    search_url: picked.filters ? links.sitePageUrl(filterSetUrl(input.locale, picked.filters)) : undefined,
    artifacts: artifacts.map((a) => ({
      id: a.id,
      name: a.name,
      short_description: a.short_description || "",
      artifact_date: a.artifact_date || "",
      location: a.location || "",
      category_names: getCategoryNames(a.categories || [], input.locale),
      image: a.main_image || "",
      url: links.artifactUrl(input.locale, a.id),
    })),
    facts: keptFacts,
    collections: Array.from(collections, ([id, count]) => ({
      id,
      name: collectionNames.get(id) || "",
      artifacts_here: count,
      url: links.collectionUrl(input.locale, id),
    })).sort((x, y) => y.artifacts_here - x.artifacts_here),
    references,
    references_url: links.referencesUrl(input.locale),
    warnings: warnings.length ? warnings : undefined,
    usage_rules: USAGE_RULES,
  };
}

export const USAGE_RULES = [
  "Every factual claim must come from `facts` (quoted or faithfully translated) and keep its link, as [artifact_name](url).",
  "Anything you invent (plot, dialogue, game mechanics, visuals) is fiction: label it as such and never present it as history.",
  "Do not attribute to an artifact a date, place or meaning that its facts do not state. If facts disagree, show both.",
  "Never put invented words or actions in the mouth of a real historical figure.",
  "Images belong to their sources: link the artifact page, do not re-host or claim them.",
  "Facts are Vietnamese source text; translate for the user but keep names of artifacts, people and places as written.",
  "Name the source: Hàm Anh Các (含英閣). For Library items, cite title, author and year as given.",
];
