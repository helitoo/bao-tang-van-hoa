/**
 * Test data for the MCP checks: FAKE rows shaped like the Supabase tables the
 * site reads (artifacts, collections, home_stats_v). Not real records: names
 * and texts are made up for tests. A few hand-written artifacts cover the
 * cases the checks assert on; generated ones bring the archive to a realistic
 * size (~1,200 artifacts, like production in Dec 2026) for the CPU budget.
 */

const HAND = [
  {
    id: 9001, name: "Rồng đá thềm điện (mẫu thử)", short_description: "Rồng đá thời Lý, mẫu thử nghiệm",
    description: "Rồng đá thềm điện là hiện vật mẫu dùng để kiểm thử. Thân rồng uốn khúc mềm mại theo kiểu rồng thời Lý.\nHoa văn mây cuộn bao quanh thân rồng. Hiện vật mẫu này không có thật.",
    artifact_date: "Thế kỷ XI", location: "Hà Nội", coordinates: null, cats: [6, 9, 21, 29], cols: [501],
    sources: ["https://archive.org/details/MN40218ucmf_6/page/n12", "https://www.facebook.com/hoavandaiviet/posts/123"],
  },
  {
    id: 9002, name: "Áo nhật bình (mẫu thử)", short_description: "Trang phục cung đình nhà Nguyễn, mẫu thử",
    description: "Áo nhật bình là trang phục mẫu dùng trong kiểm thử. Cổ áo vuông, tay rộng, thêu hoa văn.\nHiện vật mẫu này không có thật.",
    artifact_date: "Thế kỷ XIX", location: "Huế", coordinates: null, cats: [10, 15, 36], cols: [502],
    sources: ["https://archive.org/details/lerituelfunerair00dumo/mode/2up", "https://thivien.net/some/page"],
  },
  {
    id: 9003, name: "Chùa mẫu trên bản đồ (mẫu thử)", short_description: "Kiến trúc có tọa độ, mẫu thử",
    description: "Ngôi chùa mẫu dùng để kiểm thử bản đồ. Mái cong, có tượng rồng trên nóc.",
    artifact_date: "Thế kỷ XVII", location: "Bắc Ninh", coordinates: [21.1, 106.0], cats: [1, 9, 14, 34], cols: [501],
    sources: ["https://www.facebook.com/profile.php?id=61571214249611&ref=x"],
  },
  {
    id: 9004, name: "Trống đồng mẫu (mẫu thử)", short_description: "Trống đồng cổ đại, mẫu thử",
    description: "Trống đồng mẫu dùng để kiểm thử. Mặt trống có hình ngôi sao và chim bay.\nChi tiết mũ của người đánh trống được so với sách Ngàn năm áo mũ trong bản mẫu này.",
    artifact_date: "Cổ đại", location: "Thanh Hóa", coordinates: null, cats: [9, 19, 26], cols: [],
    sources: ["https://example-museum.org/collection/drum-1"],
  },
];

const WORDS = ["rồng", "phượng", "gốm", "men lam", "bình", "tượng", "chuông", "ấn", "bia", "sắc phong", "áo", "mũ", "kiếm", "đỉnh", "hoa sen", "mây", "lân", "rùa", "hạc", "trống"];
const PLACES = ["Hà Nội", "Huế", "Bắc Ninh", "Nam Định", "Thanh Hóa", "Hội An", "Sài Gòn", "Hải Dương", ""];
const DATES = ["Thế kỷ XI", "Thế kỷ XIII", "Thế kỷ XV", "Thế kỷ XVII", "Thế kỷ XIX", "Đầu thế kỷ XX", ""];
const HOSTS = ["baotanglichsu.vn", "collections.quaibranly.fr", "commons.wikimedia.org", "www.facebook.com/hoavandaiviet", "luusackimhoang.com", "znews.vn", "archive.org/details/MN40218ucmf_6"];

/** Deterministic pseudo-random numbers (same data on every run). */
function rng(seed) {
  let s = seed >>> 0;
  return () => ((s = Math.imul(s ^ (s >>> 15), 0x2c1b3c6d) + 0x9e3779b9) >>> 0) / 2 ** 32;
}

export function buildData(total = 1200) {
  const r = rng(42);
  const pick = (arr) => arr[Math.floor(r() * arr.length)];
  const rows = HAND.map((h) => row(h));
  for (let i = 0; rows.length < total; i++) {
    const w1 = pick(WORDS), w2 = pick(WORDS);
    const id = 8000 - i;
    const sentences = Array.from({ length: 4 + Math.floor(r() * 6) }, (_, k) =>
      `Câu mô tả số ${k + 1} của hiện vật giả ${id} nói về ${pick(WORDS)} và ${pick(WORDS)} ở ${pick(PLACES) || "nơi chưa rõ"}.`,
    );
    rows.push(
      row({
        id,
        name: `Hiện vật giả ${id}: ${w1} ${w2}`,
        short_description: `Mẫu thử về ${w1}`,
        description: sentences.join(" "),
        artifact_date: pick(DATES),
        location: pick(PLACES),
        coordinates: r() < 0.1 ? [10 + r() * 12, 103 + r() * 6] : null,
        cats: Array.from(new Set([1 + Math.floor(r() * 8), 9 + Math.floor(r() * 5), 14 + Math.floor(r() * 12), 26 + Math.floor(r() * 13)])),
        cols: r() < 0.3 ? [501 + Math.floor(r() * 8)] : [],
        sources: Array.from({ length: Math.floor(r() * 3) }, (_, k) => `https://${pick(HOSTS)}/item-${id}-${k}`),
      }),
    );
  }
  const collections = Array.from({ length: 8 }, (_, i) => ({
    id: 501 + i,
    name:
      i === 0
        ? "Rồng và linh vật (mẫu thử)"
        : i === 1
          ? "Trang phục cung đình (mẫu thử)"
          : i === 7
            ? "Technique du peuple Annamite, các trang sách (mẫu thử)"
            : `Bộ sưu tập giả ${i + 1}`,
    description: "Bộ sưu tập mẫu cho kiểm thử, không có thật.",
  }));
  const categoryCounts = {};
  for (const a of rows) for (const c of a.artifact_category) categoryCounts[c.category_id] = (categoryCounts[c.category_id] || 0) + 1;
  return { artifacts: rows, collections, homeStats: { total: rows.length, category_counts: categoryCounts }, books: BOOKS };
}

/** Rows of public.books / book_pages (supabase/migrations/20261210000000_books.sql), fake text. */
const BOOKS = {
  books: [
    { id: 1, name: "Le rituel funéraire des Annamites", author: "Gustave Dumoutier", language: "fr" },
    { id: 2, name: "Việt Nam phong tục", author: "Phan Kế Bính", language: "vi" },
  ],
  pages: [
    { book_id: 1, page_no: 12, page_label: "5", content: "Texte d'essai. Les rites funéraires commencent par la toilette du mort.", status: "ok", source: "ocr", has_han: true },
    { book_id: 1, page_no: 13, page_label: "6", content: "Texte d'essai. Le cercueil est placé dans la salle principale.", status: "review", source: "ocr", has_han: false },
    { book_id: 2, page_no: 40, page_label: "33", content: "Văn bản thử. Tang lễ có nhiều nghi thức, mỗi vùng một khác.", status: "ok", source: "human", has_han: false },
  ].map((p) => ({ ...p, image_url: `https://images.example.org/book-${p.book_id}/${p.page_no}.jpg` })),
};

function row(h) {
  return {
    id: h.id,
    created_at: "2026-12-01T03:00:00Z",
    status: "ACTIVE",
    main_image_url: `https://images.example.org/${h.id}.jpg`,
    name: h.name,
    short_description: h.short_description,
    description: h.description,
    supporting_image_urls: h.sources,
    author: "",
    contributor: "Kiểm thử",
    artifact_date: h.artifact_date,
    location: h.location,
    coordinates: h.coordinates,
    colors: null,
    keywords_i18n: null,
    artifact_category: h.cats.map((category_id) => ({ category_id })),
    artifact_collection: h.cols.map((collection_id) => ({ collection_id })),
  };
}
