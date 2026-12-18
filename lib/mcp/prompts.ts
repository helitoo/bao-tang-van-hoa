/**
 * MCP prompts: ready-made tasks a visitor can pick in their agent ("/" menu in
 * Claude, prompt list in other clients). Each one only tells the agent which
 * tools to call and how to use what they return; the site runs no model.
 */

type PromptArg = { name: string; description: string; required?: boolean };
type PromptDef = {
  name: string;
  title: string;
  description: string;
  arguments: PromptArg[];
  build: (a: Record<string, string>) => string;
};

const CITE =
  "Cite every artifact as [name](url) and name the source, Hàm Anh Các (含英閣). Write in the language the user writes in.";

export const PROMPTS: PromptDef[] = [
  {
    name: "research_topic",
    title: "Research a topic in the archive",
    description: "A short, sourced overview of a topic: artifacts, what their records say, collections and references (Library page) to read further.",
    arguments: [{ name: "topic", description: "2-4 words, e.g. rồng thời Lý, áo nhật bình", required: true }],
    build: ({ topic }) =>
      `Research "${topic}" in the Hàm Anh Các archive.
1. Call build_concept_brief with topic "${topic}". If it warns that the archive is thin, say so.
2. Call get_artifact on the 2-3 most relevant artifacts for their full records.
3. Write an overview built only from the returned facts and records. Separate what the sources state from your own reading, and point out gaps or disagreements.
4. End with "Read further": the collections and references the brief returned, with their links.
${CITE}`,
  },
  {
    name: "explain_artifact",
    title: "Explain one artifact",
    description: "The story of one artifact from its record, with related artifacts and sources.",
    arguments: [{ name: "artifact", description: "Artifact id or its link on the site", required: true }],
    build: ({ artifact }) =>
      `Explain the artifact ${artifact} from Hàm Anh Các.
1. Call get_artifact with id_or_url "${artifact}".
2. Tell what it is, when and where it comes from and why it matters, using only its record. Say plainly when the record does not give a date or a place.
3. Mention 2-3 related artifacts from the result and its sources (search_sources with one of its source links shows other artifacts from the same source).
${CITE}`,
  },
  {
    name: "create_culture_game",
    title: "Design a culture game from the archive",
    description: "A game (quiz, card game, puzzle, quest) whose historical details all come from real artifacts of the archive.",
    arguments: [
      { name: "topic", description: "Theme of the game, 2-4 Vietnamese words, e.g. tứ linh, gốm Chu Đậu", required: true },
      { name: "audience", description: "Who plays, e.g. học sinh THCS, khách tham quan" },
    ],
    build: ({ topic, audience }) =>
      `Design a game about "${topic}"${audience ? ` for ${audience}` : ""} using Hàm Anh Các.
1. Call build_concept_brief with topic "${topic}", purpose "game", max_facts 30, and follow its usage_rules. Drop artifacts that are not really about the topic; if no useful fact is left, try another Vietnamese wording once, then stop and say so.
2. Give: pitch, core loop, 3-5 mechanics, setting, characters and a first level or quest. Every mechanic, card or clue that states a fact uses one fact from the brief and keeps its artifact link.
3. End with "Chuyện thật" (the true story): the facts used, with links, and a separate list of what is fictional.
${CITE}`,
  },
  {
    name: "create_short_video",
    title: "Script a short video from the archive",
    description: "A 100-120 second video script in the series format of Hàm Anh Các, built on sourced facts.",
    arguments: [
      { name: "topic", description: "Subject of the video, 2-4 Vietnamese words", required: true },
      { name: "seconds", description: "Target length, default 110" },
    ],
    build: ({ topic, seconds }) =>
      `Write a ${seconds || "110"}-second video script about "${topic}" using Hàm Anh Các.
1. Call build_concept_brief with topic "${topic}" and purpose "video", and follow its usage_rules.
2. Follow video_format beat by beat. The rule or custom must come from one fact; if the facts hold none, say so and suggest another topic instead of making one up.
3. For each beat: time, visuals (the artifact page to take the image from, never re-host it) and voice-over.
4. End with "Chuyện thật": what is real, each artifact as [name](url), and which characters are fictional.
${CITE}`,
  },
  {
    name: "compare_artifacts",
    title: "Compare artifacts",
    description: "Compare 2 to 6 artifacts (style, period, use) from their records.",
    arguments: [{ name: "artifacts", description: "Ids or links, separated by commas", required: true }],
    build: ({ artifacts }) =>
      `Compare these Hàm Anh Các artifacts: ${artifacts}.
1. Call compare_artifacts with ids_or_urls set to that list.
2. Compare period, place, material or genre and use, from the records only. Say what the records cannot tell.
${CITE}`,
  },
];

export const PROMPT_BY_NAME = new Map(PROMPTS.map((p) => [p.name, p]));
