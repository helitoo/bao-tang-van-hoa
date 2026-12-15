/**
 * The Library (/references): research books, museums, pages and groups the
 * archive draws on. One list, read by the /references page and by the MCP
 * tools (list_references, get_reference), so both always show the same items.
 *
 * Fields
 * - id: stable slug, used in MCP calls and hac://reference/{id}. Never rename.
 * - title: shown as is on the page (original language, may hold author/year).
 * - title_vi: Vietnamese title when the original is not Vietnamese.
 * - author / year: only what the title states, nothing added.
 * - languages: language of the work itself (ISO 639: vi, fr, en, lzh = Hán văn).
 *   Chinese only appears as annotation (Hán tự beside a Vietnamese name), so
 *   such items stay "vi".
 * - url: only when the work is online. Matching artifact sources against it
 *   gives "artifacts that cite this item" (lib/mcp/sources.ts).
 *
 * Page order = order of this list within each kind.
 */

export type ReferenceKind = "fanpage" | "museum" | "group" | "resource" | "book";

export type Reference = {
  id: string;
  kind: ReferenceKind;
  title: string;
  title_vi?: string;
  description?: string;
  author?: string;
  year?: string;
  languages: string[];
  url?: string;
};

export const REFERENCE_KINDS: ReferenceKind[] = ["fanpage", "museum", "group", "resource", "book"];

export const REFERENCES: Reference[] = [
  // ------------------------------------------------------------ fanpages
  { id: "fanpage-hoa-van-dai-viet", kind: "fanpage", title: "Hoa văn Đại Việt", languages: ["vi"], url: "https://www.facebook.com/hoavandaiviet" },
  { id: "fanpage-dai-viet-phong-hoa", kind: "fanpage", title: "Đại Việt phong hoa - 大越豐華", languages: ["vi"], url: "https://www.facebook.com/Daivietphonghoa" },
  { id: "fanpage-bac-van-uoc-le", kind: "fanpage", title: "Bác văn ước lễ - 博文約禮", languages: ["vi"], url: "https://www.facebook.com/bacvanuocle" },
  { id: "fanpage-huyen-tinh-tac-dau", kind: "fanpage", title: "Huyền tinh tác đấu - 懸星作枓", languages: ["vi"], url: "https://www.facebook.com/huyentinhtacdau" },
  { id: "fanpage-luoc-su-toc-viet", kind: "fanpage", title: "Lược sử tộc Việt", languages: ["vi"], url: "https://www.facebook.com/lstvfanpage" },
  { id: "fanpage-dai-viet-than-thoai", kind: "fanpage", title: "Đại Việt thần thoại", languages: ["vi"], url: "https://www.facebook.com/profile.php?id=61571214249611" },
  { id: "fanpage-made-in-vietnam", kind: "fanpage", title: "Made in Vietnam", languages: ["vi"], url: "https://www.facebook.com/madeinvietnam2024" },
  { id: "fanpage-ton-lon-ton", kind: "fanpage", title: "Tòn lon ton", languages: ["vi"], url: "https://www.tiktok.com/@tonlonton92" },
  { id: "fanpage-dia-phuong-chi", kind: "fanpage", title: "Địa phương chí", languages: ["vi"], url: "https://www.tiktok.com/@diaphuongchi" },
  { id: "fanpage-buu-lien", kind: "fanpage", title: "Bửu liên - Đi cùng di sản", languages: ["vi"], url: "https://www.tiktok.com/@buulien.dicungdisan" },

  // ------------------------------------------------------------- museums
  { id: "museum-quai-branly", kind: "museum", title: "Musée du Quai Branly - Jacques Chirac", languages: ["fr"], url: "https://collections.quaibranly.fr" },
  { id: "museum-efeo", kind: "museum", title: "École Française d'extrême-orient (Viện Viễn đông bác cổ)", title_vi: "Viện Viễn đông bác cổ", languages: ["fr"], url: "https://www.efeo.fr/" },
  { id: "museum-my-thuat-viet-nam", kind: "museum", title: "Bảo tàng Mỹ thuật Việt Nam", languages: ["vi"], url: "https://www.facebook.com/baotangmythuat" },
  { id: "museum-lich-su-tphcm", kind: "museum", title: "Bảo tàng Lịch sử Thành phố Hồ Chí Minh", languages: ["vi"], url: "https://www.facebook.com/baotanglichsu" },
  { id: "museum-lich-su-quoc-gia", kind: "museum", title: "Bảo tàng Lịch sử Quốc gia", languages: ["vi"], url: "https://www.facebook.com/BTLSQG.VNMH" },
  { id: "museum-co-do-hue", kind: "museum", title: "Trung tâm Bảo tồn Di tích Cố đô Huế", languages: ["vi"], url: "https://www.facebook.com/hueworldheritage.org.vn" },

  // -------------------------------------------------------------- groups
  { id: "group-hoang-trieu-hau-le", kind: "group", title: "Hoàng triều Hậu Lê", languages: ["vi"], url: "https://www.facebook.com/groups/423701537299844" },
  { id: "group-dai-viet-co-phong", kind: "group", title: "Đại Việt cổ phong", languages: ["vi"], url: "https://www.facebook.com/groups/630359420385614" },
  { id: "group-hue-co-phong", kind: "group", title: "Huế cổ phong", languages: ["vi"], url: "https://www.facebook.com/groups/462469104898861" },
  { id: "group-hoa-van-co", kind: "group", title: "Hoa văn cổ", languages: ["vi"], url: "https://www.facebook.com/groups/24094649860154804" },

  // ----------------------------------------------------------- resources
  { id: "resource-hoa-van-dai-viet", kind: "resource", title: "Hoa văn Đại Việt", languages: ["vi"], url: "https://hoavandaiviet.vn/" },
  { id: "resource-dai-nam-hoa-van-man-luc", kind: "resource", title: "Đại Nam hoa văn mạn lục", languages: ["vi"], url: "https://drive.google.com/drive/folders/1EWKhUWLbnvn9UmI-2ZGx7NnSZkqrymtm?usp=sharing" },
  { id: "resource-thi-vien", kind: "resource", title: "Thi viện", languages: ["vi"], url: "https://www.thivien.net/" },
  { id: "resource-tu-dien-han-nom", kind: "resource", title: "Từ điển Hán Nôm", languages: ["vi"], url: "https://hvdic.thivien.net/" },

  // --------------------------------------------------------------- books
  { id: "book-linh-nam-chich-quai", kind: "book", title: "嶺南摭怪", title_vi: "Lĩnh Nam chích quái", description: "Những chuyện thần thánh, ma quỷ kỳ dị ở nước ta.", languages: ["lzh"] },
  { id: "book-viet-dien-u-linh-tap", kind: "book", title: "越甸幽靈集 (Lý Tế Xuyên, 1329)", title_vi: "Việt điện u linh tập", description: "Những thần tích ở nước ta.", author: "Lý Tế Xuyên", year: "1329", languages: ["lzh"] },
  { id: "book-kingdom-of-tonqueen", kind: "book", title: "A Description of the Kingdom of Tonqueen (Samuel Baron, 1685)", title_vi: "Mô tả vương quốc Đàng Ngoài", description: "Ghi chép tổng hợp về phong tục, tập quán, trang phục,... ở vùng Bắc bộ thời Lê Trung hưng.", author: "Samuel Baron", year: "1685", languages: ["en"] },
  { id: "book-symboles-emblemes-culte", kind: "book", title: "Les symboles, les emblèmes et les accessoires du culte chez les Annamites (Gustave Dumoutier, 1891)", title_vi: "Biểu tượng, phù hiệu và đồ thờ của người An Nam", description: "Mỹ thuật cổ trong các vật phẩm tâm linh truyền thống Việt Nam.", author: "Gustave Dumoutier", year: "1891", languages: ["fr"], url: "https://archive.org/details/MN40218ucmf_6/mode/1up" },
  { id: "book-psychologie-peuple-annamite", kind: "book", title: "Psychologie du peuple Annamites (Paul Giran, 1904)", title_vi: "Tâm lý người An Nam", description: "Tính cách dân tộc, tiến trình lịch sử, tri thức, xã hội và chính trị.", author: "Paul Giran", year: "1904", languages: ["fr"] },
  { id: "book-rituel-funeraire", kind: "book", title: "Le rituel funéraire des Annamites (Gustave Dumoutier, 1904)", title_vi: "Tang lễ của người An Nam", description: "Nghiên cứu dân tộc học về tín ngưỡng cổ truyền.", author: "Gustave Dumoutier", year: "1904", languages: ["fr"], url: "https://archive.org/details/lerituelfunerair00dumo/mode/1up" },
  { id: "book-technique-peuple-annamite", kind: "book", title: "Technique du peuple Annamite (Henri Oger, 1909)", title_vi: "Kỹ thuật của người An Nam", description: "Ghi chép tổng hợp về phong tục, tập quán, trang phục,... ở vùng Bắc bộ thời Pháp thuộc.", author: "Henri Oger", year: "1909", languages: ["fr"] },
  { id: "book-magie-religion-annamites", kind: "book", title: "Magie & religion annamites (Paul Giran, 1912)", title_vi: "Phù thuật & Tín ngưỡng An Nam", description: "Nhập môn triết học văn minh của người An Nam.", author: "Paul Giran", year: "1912", languages: ["fr"] },
  { id: "book-viet-nam-phong-tuc", kind: "book", title: "Việt Nam phong tục (Phan Kế Bính, 1915)", description: "Sách ghi chép những phong tục ở nước ta.", author: "Phan Kế Bính", year: "1915", languages: ["vi"] },
  { id: "book-musee-khai-dinh", kind: "book", title: "Historique du musée, Sélection d'objets d'art et meubles conserves au musée Khai-Dinh et notices les concernant (P.Jabouille - J.H. Peyssonnaux, 1931)", title_vi: "Lược sử Bảo tàng, Tuyển tập hiện vật tại bảo tàng Khải Định", description: "Tuyển tập hiện vật ở Bảo tàng Khải Định", author: "P. Jabouille, J.H. Peyssonnaux", year: "1931", languages: ["fr"], url: "https://humazur.univ-cotedazur.fr/files/original/b5bd6b7ef65d74311255ea42f2d2e0134e6a6058.pdf" },
  { id: "book-ngan-nam-ao-mu", kind: "book", title: "Ngàn năm áo mũ (Trần Quang Đức, 2013)", description: "Lịch sử trang phục Việt Nam giai đoạn 1009 - 1945.", author: "Trần Quang Đức", year: "2013", languages: ["vi"] },
  { id: "book-bavh", kind: "book", title: "Bulletin des Amis du Vieux Hué (BAVH) (Léopold Cadière, 1914 - 1944)", title_vi: "Hội Những người bạn Cố đô Huế", description: "Ghi chép tổng hợp về phong tục, tập quán, trang phục,... ở Huế thời Pháp thuộc.", author: "Léopold Cadière", year: "1914 - 1944", languages: ["fr"] },
  { id: "book-loi-dong-tinh-phi", kind: "book", title: "Lôi động, Tinh phi (Đông Nguyễn, Kaovjets Ngujens)", description: "Khảo cứu về súng đạn người Việt.", author: "Đông Nguyễn, Kaovjets Ngujens", languages: ["vi"] },
  { id: "book-ki-cong-dieu-nghe", kind: "book", title: "Kì công diệu nghệ (Đông Nguyễn, Kaovjets Ngujens, Phan Cẩm Thượng (hiệu đính))", description: "Một số kỹ thuật và công nghệ trên dải đất hình chữ S trước thế kỷ XX.", author: "Đông Nguyễn, Kaovjets Ngujens, Phan Cẩm Thượng (hiệu đính)", languages: ["vi"] },
  { id: "book-than-long-kich-thuy", kind: "book", title: "Thần Long Kích Thủy (Đông Nguyễn, Kaovjets Ngujens, Đỗ Thái Bình - Trần Trọng Dương (hiệu đính))", description: "Lịch sử thuyền chiến Việt Nam.", author: "Đông Nguyễn, Kaovjets Ngujens, Đỗ Thái Bình - Trần Trọng Dương (hiệu đính)", languages: ["vi"] },
];

export const REFERENCE_BY_ID = new Map(REFERENCES.map((x) => [x.id, x]));

export function referencesOfKind(kind: ReferenceKind): Reference[] {
  return REFERENCES.filter((x) => x.kind === kind);
}
