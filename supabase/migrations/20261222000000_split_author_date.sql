-- Split artifacts.author and artifacts.artifact_date into five columns:
--   original_author (Bởi)       who made the work (painter, sculptor, author)
--   photographer    (Chụp)      who took the photo / where the image comes from
--   archive         (Lưu tại)   where the work is kept
--   original_date   (Niên đại gốc)  earliest date the artifact looked as shown
--   publish_date    (Ngày xuất bản) date of the drawing / photo / publication
-- The old columns stay until 20261222000001 drops them, after the Vercel deploy
-- and the site Publish that stop reading them. Rules agreed with helitoo on
-- 2026-12-22 (PR "Split author / artifact_date").

alter table public.artifacts
  add column if not exists original_author text,
  add column if not exists photographer text,
  add column if not exists archive text,
  add column if not exists original_date text,
  add column if not exists publish_date text;

-- Old search columns read author / artifact_date: drop them before the
-- backfill (no tsvector / GIN work on every update), re-added below.
drop index if exists public.artifacts_search_tsv_idx;
drop index if exists public.artifacts_search_tsv_vi_idx;
alter table public.artifacts
  drop column if exists search_tsv,
  drop column if exists search_tsv_vi;

-- ------------------------------------------------------------- author
-- Every distinct author value at the time of writing, split by hand-checked
-- rules: "Ảnh: X", newspapers and "(nhiếp ảnh gia)" -> photographer;
-- painters / authors -> original_author; museums and "[hiện] lưu tại Y" ->
-- archive; "Không rõ tác giả" / "Khuyết danh" -> nothing.
update public.artifacts a
set original_author = m.o, photographer = m.p, archive = m.r
from (values
    ('Albert Marie Victor Bellenger (thợ khắc), A. Heine (người vẽ), lưu tại Musée du quai Branly - Jacques Chirac', 'Albert Marie Victor Bellenger (thợ khắc), A. Heine (người vẽ)', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Alfred Lenoir (nhà điêu khắc), lưu tại Musée du quai Branly - Jacques Chirac', 'Alfred Lenoir', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Ảnh', null, null, null),
    ('Ảnh : Bảo tàng Lâm Đồng', null, 'Bảo tàng Lâm Đồng', null),
    ('Ảnh : Báo Tuổi Trẻ', null, 'Báo Tuổi Trẻ', null),
    ('Ảnh : Lucia D’Amato', null, 'Lucia D’Amato', null),
    ('Ảnh : Lưu Sắc KIm Hoàng', null, 'Lưu Sắc Kim Hoàng', null),
    ('Ảnh: Báo Lao động', null, 'Báo Lao động', null),
    ('Ảnh: Bảo tàng Lịch sử Quốc gia', null, 'Bảo tàng Lịch sử Quốc gia', null),
    ('Ảnh: Báo Thanh Niên ; Bảo tàng TP.HCM', null, 'Báo Thanh Niên', 'Bảo tàng TP.HCM'),
    ('Ảnh: Báo Thanh niên, lưu tại Bảo tàng Lịch sử Quốc gia', null, 'Báo Thanh niên', 'Bảo tàng Lịch sử Quốc gia'),
    ('Ảnh: Báo Tuổi trẻ', null, 'Báo Tuổi trẻ', null),
    ('Ảnh: Bảo VnExpress', null, 'Báo VnExpress', null),
    ('Ảnh: Barrysphere', null, 'Barrysphere', null),
    ('Ảnh: Chốn Thiêng', null, 'Chốn Thiêng', null),
    ('Ảnh: congdankhuyenhoc', null, 'congdankhuyenhoc', null),
    ('Ảnh: Cổng thông tin điện tử Thành phố Đà Nẵng', null, 'Cổng thông tin điện tử Thành phố Đà Nẵng', null),
    ('Ảnh: Di tích Văn Miếu-Quốc Tử Giám', null, 'Di tích Văn Miếu-Quốc Tử Giám', null),
    ('Ảnh: Đại Nam hoa văn mạn lục', null, 'Đại Nam hoa văn mạn lục', null),
    ('Ảnh: Đình Minh', null, 'Đình Minh', null),
    ('Ảnh: Đông Sơn', null, 'Đông Sơn', null),
    ('Ảnh: Elle Decoration', null, 'Elle Decoration', null),
    ('Ảnh: Fanpage Tranh Kim Hoàng', null, 'Fanpage Tranh Kim Hoàng', null),
    ('Ảnh: Hiếu Trần', null, 'Hiếu Trần', null),
    ('Ảnh: Hoàng Phúc', null, 'Hoàng Phúc', null),
    ('Ảnh: Hue, Trully Vietnam', null, 'Hue, Trully Vietnam', null),
    ('Ảnh: Invaluable', null, 'Invaluable', null),
    ('Ảnh: Khám phá Huế', null, 'Khám phá Huế', null),
    ('Ảnh: Không Tồn Tại, hiện lưu tại Bảo tàng Lịch sử Quốc gia', null, 'Không Tồn Tại', 'Bảo tàng Lịch sử Quốc gia'),
    ('Ảnh: Lê Hoàng', null, 'Lê Hoàng', null),
    ('Ảnh: Lược sử tộc Việt', null, 'Lược sử tộc Việt', null),
    ('Ảnh: Lược sử tộc Việt, Asian Civilization Museum (Singapore)', null, 'Lược sử tộc Việt', 'Asian Civilization Museum (Singapore)'),
    ('Ảnh: Lược sử tộc Việt, Bảo tàng Lịch sử Quốc gia', null, 'Lược sử tộc Việt', 'Bảo tàng Lịch sử Quốc gia'),
    ('Ảnh: Lược sử tộc Việt, Bảo tàng Thanh Hóa', null, 'Lược sử tộc Việt', 'Bảo tàng Thanh Hóa'),
    ('Ảnh: Lược sử tộc Việt, Barbier Mueller', null, 'Lược sử tộc Việt', 'Barbier Mueller'),
    ('Ảnh: Lưu Sắc Kim Hoàng', null, 'Lưu Sắc Kim Hoàng', null),
    ('Ảnh: Minh Hải', null, 'Minh Hải', null),
    ('Ảnh: Ngọc Long', null, 'Ngọc Long', null),
    ('Ảnh: Nguyen Phong', null, 'Nguyen Phong', null),
    ('Ảnh: Nguyễn Phong', null, 'Nguyễn Phong', null),
    ('Ảnh: Nguyễn Trần Anh Phong', null, 'Nguyễn Trần Anh Phong', null),
    ('Ảnh: Nhật Linh/Như Việt Lưu', null, 'Nhật Linh/Như Việt Lưu', null),
    ('Ảnh: Ninh Mạnh Thắng', null, 'Ninh Mạnh Thắng', null),
    ('Ảnh: Phạm Hữu', null, 'Phạm Hữu', null),
    ('Ảnh: Phượt 3 miền', null, 'Phượt 3 miền', null),
    ('Ảnh: Quốc Nam', null, 'Quốc Nam', null),
    ('Ảnh: Redsvn', null, 'Redsvn', null),
    ('Ảnh: Redsvn, hiện lưu tại Bảo tàng Mỹ thuật Việt Nam', null, 'Redsvn', 'Bảo tàng Mỹ thuật Việt Nam'),
    ('Ảnh: Sở du lịch Thành phố Huế', null, 'Sở du lịch Thành phố Huế', null),
    ('Ảnh: Thanh Tùng - TTXVN', null, 'Thanh Tùng - TTXVN', null),
    ('Ảnh: Thông tấn xã Việt Nam', null, 'Thông tấn xã Việt Nam', null),
    ('Ảnh: trandainghia.edu.vn', null, 'trandainghia.edu.vn', null),
    ('Ảnh: Tranh dân gian Kim Hoàng', null, 'Tranh dân gian Kim Hoàng', null),
    ('Ảnh: tranhhangtrong.vn', null, 'tranhhangtrong.vn', null),
    ('Ảnh: Trần Quang Đức', null, 'Trần Quang Đức', null),
    ('Ảnh: Trung tâm Bảo tồn di sản Thăng Long - Hà Nội', null, 'Trung tâm Bảo tồn di sản Thăng Long - Hà Nội', null),
    ('Ảnh: Trung tâm bảo tồn di tích Cố đô Huế', null, 'Trung tâm bảo tồn di tích Cố đô Huế', null),
    ('Ảnh: Trung tâm Bảo tồn Di tích Cố đô Huế', null, 'Trung tâm Bảo tồn Di tích Cố đô Huế', null),
    ('Ảnh: vanmieu.gov.vn', null, 'vanmieu.gov.vn', null),
    ('Ảnh: Văn Việt', null, 'Văn Việt', null),
    ('Ảnh: VietnamTravel', null, 'VietnamTravel', null),
    ('Ảnh: vntrip', null, 'vntrip', null),
    ('Ảnh: Wikipedia', null, 'Wikipedia', null),
    ('Ảnh: Xuân Đạt', null, 'Xuân Đạt', null),
    ('Ảnh: Znews', null, 'Znews', null),
    ('Balclis', null, null, 'Balclis'),
    ('Bản phục chế hiện lưu trữ tại Bảo tàng Lịch sử Quốc gia, Bảo tàng Lịch sử TP.HCM', null, null, 'Bảo tàng Lịch sử Quốc gia, Bảo tàng Lịch sử TP.HCM'),
    ('Ban Quản lý di tích và du lịch Mỹ Sơn', null, null, 'Ban Quản lý di tích và du lịch Mỹ Sơn'),
    ('Báo Bà Rịa - Vũng Tàu', null, 'Báo Bà Rịa - Vũng Tàu', null),
    ('Báo Dân trí', null, 'Báo Dân trí', null),
    ('Báo Dân Việt', null, 'Báo Dân Việt', null),
    ('Báo Dân Việt, hiện lưu trữ tại đền Thượng, Cổ Loa', null, 'Báo Dân Việt', 'Đền Thượng, Cổ Loa'),
    ('Báo Giáo dục thời đại', null, 'Báo Giáo dục thời đại', null),
    ('Báo Lao động', null, 'Báo Lao động', null),
    ('Báo Lao động, hiện lưu trữ tại bảo tàng Nam Định', null, 'Báo Lao động', 'Bảo tàng Nam Định'),
    ('Bảo tàng Bà Rịa - Vũng Tàu', null, null, 'Bảo tàng Bà Rịa - Vũng Tàu'),
    ('Bảo tàng Bắc Ninh', null, null, 'Bảo tàng Bắc Ninh'),
    ('Bảo tàng Bình Định', null, null, 'Bảo tàng Bình Định'),
    ('Bảo tàng Cổ vật Cung đình Huế', null, null, 'Bảo tàng Cổ vật Cung đình Huế'),
    ('Bảo tàng Điêu khắc Chăm (Đà Nẵng)', null, null, 'Bảo tàng Điêu khắc Chăm (Đà Nẵng)'),
    ('Bảo tàng Đồng Nai', null, null, 'Bảo tàng Đồng Nai'),
    ('Bảo tàng Hải Phòng', null, null, 'Bảo tàng Hải Phòng'),
    ('Bảo tàng Hoàng gia Nam Hồng (Bắc Ninh)', null, null, 'Bảo tàng Hoàng gia Nam Hồng (Bắc Ninh)'),
    ('Bảo tàng Hùng vương (Phú Thọ)', null, null, 'Bảo tàng Hùng vương (Phú Thọ)'),
    ('Bảo tàng Hưng Yên', null, null, 'Bảo tàng Hưng Yên'),
    ('Bảo tàng Lịch sử Quốc gia', null, null, 'Bảo tàng Lịch sử Quốc gia'),
    ('Bảo tàng Lịch sử Quốc gia, Gary Todd (Flickr)', null, 'Gary Todd (Flickr)', 'Bảo tàng Lịch sử Quốc gia'),
    ('Bảo tàng Lịch sử Quốc gia, hiện lưu trữ tại Bảo tàng Hà Tĩnh', null, 'Bảo tàng Lịch sử Quốc gia', 'Bảo tàng Hà Tĩnh'),
    ('Bảo tàng Lịch sử TP.HCM', null, null, 'Bảo tàng Lịch sử TP.HCM'),
    ('Bảo tàng Lịch sử TP.HCM, Gary Todd (Flickr)', null, 'Gary Todd (Flickr)', 'Bảo tàng Lịch sử TP.HCM'),
    ('Bảo tàng Mỹ thuật Việt Nam', null, null, 'Bảo tàng Mỹ thuật Việt Nam'),
    ('Bảo tàng Nam Định', null, null, 'Bảo tàng Nam Định'),
    ('Bảo tàng Phạm Huy Thông', null, null, 'Bảo tàng Phạm Huy Thông'),
    ('Bảo tàng Quảng Ninh', null, null, 'Bảo tàng Quảng Ninh'),
    ('Bảo tàng Thanh Hóa', null, null, 'Bảo tàng Thanh Hóa'),
    ('Bảo tàng Thanh Hóa, Ảnh: Lược sử tộc Việt', null, 'Lược sử tộc Việt', 'Bảo tàng Thanh Hóa'),
    ('Bảo tàng tỉnh Bình Dương', null, null, 'Bảo tàng tỉnh Bình Dương'),
    ('Bảo tàng tỉnh Nam Định', null, null, 'Bảo tàng tỉnh Nam Định'),
    ('Báo Tuổi trẻ', null, 'Báo Tuổi trẻ', null),
    ('Báo Vietnamnet', null, 'Báo Vietnamnet', null),
    ('Báo Vietnamplus', null, 'Báo Vietnamplus', null),
    ('Báo VnExpress', null, 'Báo VnExpress', null),
    ('Be Vietnamese', null, 'Be Vietnamese', null),
    ('Béatrice Hatala (nhiếp ảnh gia), lưu tại Musée du quai Branly - Jacques Chirac', null, 'Béatrice Hatala', 'Musée du quai Branly - Jacques Chirac'),
    ('Bibliothèque nationale de France', null, null, 'Bibliothèque nationale de France'),
    ('Bộ sưu tập của NCC. Trịnh Bách', null, null, 'Bộ sưu tập của NCC. Trịnh Bách'),
    ('Christian Lemzaouda (nhiếp ảnh gia), lưu tại Musée du quai Branly - Jacques Chirac', null, 'Christian Lemzaouda', 'Musée du quai Branly - Jacques Chirac'),
    ('Chủ tịch Hồ Chí Minh', 'Chủ tịch Hồ Chí Minh', null, null),
    ('Chủ tịch Hồ Chí MInh', 'Chủ tịch Hồ Chí Minh', null, null),
    ('Chùa Bút Tháp, Trí Quả, Bắc Ninh', null, null, 'Chùa Bút Tháp, Trí Quả, Bắc Ninh'),
    ('Chùa Phật Tích, Tiên Du, Bắc Ninh', null, null, 'Chùa Phật Tích, Tiên Du, Bắc Ninh'),
    ('CLB Thư pháp Bách Khoa, hiện lưu trữ tại Bảo tàng Lịch sử Quốc gia', null, 'CLB Thư pháp Bách Khoa', 'Bảo tàng Lịch sử Quốc gia'),
    ('Cừu Anh', 'Cừu Anh', null, null),
    ('Daniel Ponsard (nhiếp ảnh gia), lưu tại Musée du quai Branly - Jacques Chirac', null, 'Daniel Ponsard', 'Musée du quai Branly - Jacques Chirac'),
    ('Delon Hoebanx', null, 'Delon Hoebanx', null),
    ('Di Luân đường, Quốc tử giám, Huế', null, null, 'Di Luân đường, Quốc tử giám, Huế'),
    ('Di sản thế giới Côn Sơn', null, null, 'Di sản thế giới Côn Sơn'),
    ('Di sản thế giới Côn Sơn - Kiếp Bạc', null, null, 'Di sản thế giới Côn Sơn - Kiếp Bạc'),
    ('Dorine Destable (nhiếp ảnh gia), lưu tại Musée du quai Branly - Jacques Chirac', null, 'Dorine Destable', 'Musée du quai Branly - Jacques Chirac'),
    ('Emile Gallois (người vẽ), lưu tại Musée du quai Branly - Jacques Chirac', 'Emile Gallois', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Ernestine Villaudière (họa sĩ), lưu tại Musée du quai Branly - Jacques Chirac', 'Ernestine Villaudière', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Félix Fournery (nhà điêu khắc), lưu tại Musée du quai Branly - Jacques Chirac', 'Félix Fournery', null, 'Musée du quai Branly - Jacques Chirac'),
    ('G. Fréville (họa sĩ), lưu tại Musée du quai Branly - Jacques Chirac', 'G. Fréville', null, 'Musée du quai Branly - Jacques Chirac'),
    ('G. Fréville (người vẽ), lưu tại Musée du quai Branly - Jacques Chirac', 'G. Fréville', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Georges Khanh (nhà điêu khắc), lưu tại Musée du quai Branly - Jacques Chirac', 'Georges Khanh', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Gustave Dumoutier', 'Gustave Dumoutier', null, null),
    ('Gustave Hierholtz (nhà điêu khắc), lưu tại Musée du quai Branly - Jacques Chirac', 'Gustave Hierholtz', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Henri Oger', 'Henri Oger', null, null),
    ('Hiện lưu tại Musée du quai Branly - Jacques Chirac', null, null, 'Musée du quai Branly - Jacques Chirac'),
    ('Hội Tùy Hỉ, hiện lưu trữ tại bảo tàng Hà Nội', null, 'Hội Tùy Hỉ', 'Bảo tàng Hà Nội'),
    ('Indiana University Bloomington', null, null, 'Indiana University Bloomington'),
    ('Jacques Grasset de Saint-Sauveur (người vẽ), Lachaussée Jne (thợ khắc), lưu tại Musée du quai Branly - Jacques Chirac', 'Jacques Grasset de Saint-Sauveur (người vẽ), Lachaussée Jne (thợ khắc)', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Jean Larivière (nhiếp ảnh gia), lưu tại Musée du quai Branly - Jacques Chirac', null, 'Jean Larivière', 'Musée du quai Branly - Jacques Chirac'),
    ('José Oster (nhiếp ảnh gia), lưu tại Musée du quai Branly - Jacques Chirac', null, 'José Oster', 'Musée du quai Branly - Jacques Chirac'),
    ('Karim Gussenmayer (Bỉ), trường Đại học Khoa học xã hội và Nhân văn - ĐHQG-HCM', null, 'Karim Gussenmayer (Bỉ)', 'Trường Đại học Khoa học xã hội và Nhân văn - ĐHQG-HCM'),
    ('Không rõ tác giả, lưu tại Musée du quai Branly - Jacques Chirac', null, null, 'Musée du quai Branly - Jacques Chirac'),
    ('Khu di tích lịch sử đền Hùng', null, null, 'Khu di tích lịch sử đền Hùng'),
    ('Khuyết danh (người vẽ), lưu tại Musée du quai Branly - Jacques Chirac', null, null, 'Musée du quai Branly - Jacques Chirac'),
    ('Khuyết danh (nhiếp ảnh gia), lưu tại Musée du quai Branly - Jacques Chirac', null, null, 'Musée du quai Branly - Jacques Chirac'),
    ('Khuyết danh (thợ khắc), lưu tại Musée du quai Branly - Jacques Chirac', null, null, 'Musée du quai Branly - Jacques Chirac'),
    ('Kinh thành Huế', null, null, 'Kinh thành Huế'),
    ('Kinh thành Huế ; Ảnh : VTC news', null, 'VTC news', 'Kinh thành Huế'),
    ('Kyle Kyle', null, 'Kyle Kyle', null),
    ('Léopold Michel Cadière', 'Léopold Michel Cadière', null, null),
    ('Louis Delaporte (theo mẫu của), Eugène Cicéri (nhà in), Ange-Louis Janet (thợ in thạch bản), Rose-Joseph Lemercier (nhà in), lưu tại Musée du quai Branly - Jacques Chirac', 'Louis Delaporte (theo mẫu của), Eugène Cicéri (nhà in), Ange-Louis Janet (thợ in thạch bản), Rose-Joseph Lemercier (nhà in)', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Lưu tại Paris Museés.', null, null, 'Paris Musées'),
    ('Lưu tại Viện Thông tin Khoa học xã hội', null, null, 'Viện Thông tin Khoa học xã hội'),
    ('Lưu trữ tại Bảo tàng Liêu Ninh (Trung Quốc)', null, null, 'Bảo tàng Liêu Ninh (Trung Quốc)'),
    ('Lý Thừa Ân', 'Lý Thừa Ân', null, null),
    ('Maryse Delaplanche (nhiếp ảnh gia), lưu tại Musée du quai Branly - Jacques Chirac', null, 'Maryse Delaplanche', 'Musée du quai Branly - Jacques Chirac'),
    ('Musée de l''Armée', null, null, 'Musée de l''Armée'),
    ('Musée du quai Branly - Jacques Chirac', null, null, 'Musée du quai Branly - Jacques Chirac'),
    ('Musée du Quai Branly – Jacques Chirac', null, null, 'Musée du quai Branly - Jacques Chirac'),
    ('Museum of Fine Arts (Boston, USA)', null, null, 'Museum of Fine Arts (Boston, USA)'),
    ('Nghệ nhân Vũ Kim Lộc phục dựng', 'Vũ Kim Lộc (phục dựng)', null, null),
    ('Nguyễn Anh', 'Nguyễn Anh', null, null),
    ('Nguyễn Đức Minh soạn, Tạ Tuấn viết, Lê Liễu khắc', 'Nguyễn Đức Minh soạn, Tạ Tuấn viết, Lê Liễu khắc', null, null),
    ('Nguyễn Thứ, hiện lưu tại Musée du quai Branly - Jacques Chirac', 'Nguyễn Thứ', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Nguyễn Trãi', 'Nguyễn Trãi', null, null),
    ('Nguyễn Văn Nhân, hiện lưu một phần tại Bảo tàng Lịch sử Quốc gia', 'Nguyễn Văn Nhân', null, 'Bảo tàng Lịch sử Quốc gia'),
    ('Nguyễn Văn Nhân, hiện lưu tại Musée du quai Branly - Jacques Chirac', 'Nguyễn Văn Nhân', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Nguyễn Văn Nhân, hiện lưu tại National Gallery Singapore', 'Nguyễn Văn Nhân', null, 'National Gallery Singapore'),
    ('Nhiều tác giả', 'Nhiều tác giả', null, null),
    ('Oriental Lith. Press', 'Oriental Lith. Press', null, null),
    ('Paris Museés', null, null, 'Paris Musées'),
    ('Paul Sarrut (người vẽ), lưu tại Musée du quai Branly - Jacques Chirac', 'Paul Sarrut', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Potteau, Jacques-Philippe, lưu tại Musée du quai Branly - Jacques Chirac', 'Potteau, Jacques-Philippe', null, 'Musée du quai Branly - Jacques Chirac'),
    ('René Pia (người vẽ), lưu tại Musée du quai Branly - Jacques Chirac', 'René Pia', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Samuel Baron', 'Samuel Baron', null, null),
    ('Tạp chí Văn nghệ Ninh Bình', null, 'Tạp chí Văn nghệ Ninh Bình', null),
    ('Théodore Rivière (nghệ sĩ), lưu tại Musée du quai Branly - Jacques Chirac', 'Théodore Rivière', null, 'Musée du quai Branly - Jacques Chirac'),
    ('Tô Hán Thần', 'Tô Hán Thần', null, null),
    ('Trung tâm bảo tồn di tích cố đô Huế', null, null, 'Trung tâm bảo tồn di tích cố đô Huế'),
    ('Trung tâm Hoạt động Văn hóa Khoa học Văn Miếu – Quốc Tử Giám', null, null, 'Trung tâm Hoạt động Văn hóa Khoa học Văn Miếu – Quốc Tử Giám'),
    ('Trung tâm lưu trữ quốc gia I', null, null, 'Trung tâm lưu trữ quốc gia I'),
    ('Văn Miếu - Quốc Tử Giám - Viên ngọc quý giữa lòng Hà Nội', null, 'Văn Miếu - Quốc Tử Giám - Viên ngọc quý giữa lòng Hà Nội', null),
    ('Vu Cao Dam (nhà điêu khắc), lưu tại Musée du quai Branly - Jacques Chirac', 'Vu Cao Dam', null, 'Musée du quai Branly - Jacques Chirac')
) as m(author, o, p, r)
where a.author = m.author;

-- -------------------------------------------------------------- dates
-- Drawing / photo series: the old date is the date of the picture. Their
-- scenes are contemporary (original = publish), except Cadière (L'art à Hué,
-- 1919), which draws older Nguyễn buildings and decor: filled from the
-- categories below, with the known building dates.
-- "(thời điểm chụp ảnh)": photo date; the object is filled from categories.
with d as (
  select id, author, name,
    case
      when artifact_date = '(Lỗi)' then null
      when artifact_date = '1K 19' or id = 689 then 'TK 19'
      else nullif(btrim(artifact_date), '')
    end as v
  from public.artifacts
),
k as (
  select id, v,
    v ~ '\(thời điểm chụp ảnh\)' as photo,
    author = 'Léopold Michel Cadière' as cadiere,
    author ~ '^(Léopold Michel Cadière|Gustave Dumoutier|Henri Oger|Samuel Baron|Nguyễn Văn Nhân|Nguyễn Thứ|Potteau|Tô Hán Thần|Cừu Anh)'
      or author ~ 'Paris Muse' or name ~ '^Tranh vẽ' as series
  from d
)
update public.artifacts a set
  publish_date = case
    when k.photo then btrim(regexp_replace(k.v, '\s*\(thời điểm chụp ảnh\)', ''))
    when k.series then k.v
  end,
  original_date = case
    when a.id = 684 then '1888'
    when a.id in (672, 673) then '1848'
    when a.id in (682, 683) then '1806'
    when a.id in (523, 524) then '1834'
    when a.id = 845 then 'TK 11 - 13'
    when k.photo or k.cadiere then null
    else k.v
  end
from k
where k.id = a.id;

-- Empty original dates: from the era categories, earliest start to latest end.
-- Same table as eraDate() in lib/consts/categories.ts. Centuries, BC < 0;
-- -2 = Cổ đại ("Trước TK 1 TCN").
with eras(cat_id, s, e) as (values
  (26, -2, -2),  -- Cổ đại
  (27, 2, 19),   -- Champa
  (28, 10, 10),  -- Thời kỳ độc lập sau Bắc thuộc
  (29, 11, 13),  -- Nhà Lý
  (30, 13, 15),  -- Nhà Trần
  (31, 15, 15),  -- Nhà Hồ
  (32, 15, 16),  -- Nhà Lê sơ
  (33, 15, 15),  -- Nhà Mạc
  (34, 16, 19),  -- Nhà Lê trung hưng
  (35, 19, 19),  -- Nhà Tây sơn
  (36, 19, 20),  -- Nhà Nguyễn
  (37, -1, 10),  -- Bắc thuộc
  (38, 20, 20)   -- Pháp thuộc
),
r as (
  select ac.artifact_id, min(eras.s) as s, max(eras.e) as e
  from public.artifact_category ac
  join eras on eras.cat_id = ac.category_id
  group by ac.artifact_id
),
f as (
  select artifact_id, s, e,
    case when s < -1 then 'Trước TK 1 TCN'
         when s < 0 then 'TK ' || (-s)::text || ' TCN'
         else 'TK ' || s::text end as start_label
  from r
)
update public.artifacts a set original_date = case
    when f.s = f.e then f.start_label
    when f.s < 0 then f.start_label || ' - TK ' || f.e::text || ' CN'
    else 'TK ' || f.s::text || ' - ' || f.e::text
  end
from f
where f.artifact_id = a.id and a.original_date is null;

-- ------------------------------------------------------ search columns
-- As in 20261218000000_static_site.sql, group C = the five new fields + location.
-- (The old columns were dropped at the top of this file.)
alter table public.artifacts
  add column search_tsv tsvector
    generated always as (
      setweight(to_tsvector('pg_catalog.simple', public.f_unaccent(coalesce(name, ''))), 'A') ||
      setweight(to_tsvector('pg_catalog.simple', public.f_unaccent(coalesce(short_description, ''))), 'B') ||
      setweight(to_tsvector('pg_catalog.simple', public.f_unaccent(
        coalesce(original_author, '') || ' ' || coalesce(photographer, '') || ' ' ||
        coalesce(archive, '') || ' ' || coalesce(location, '') || ' ' ||
        coalesce(original_date, '') || ' ' || coalesce(publish_date, ''))), 'C') ||
      setweight(to_tsvector('pg_catalog.simple', public.f_unaccent(coalesce(description, ''))), 'D')
    ) stored,
  add column search_tsv_vi tsvector
    generated always as (
      setweight(to_tsvector('pg_catalog.simple', coalesce(name, '')), 'A') ||
      setweight(to_tsvector('pg_catalog.simple', coalesce(short_description, '')), 'B') ||
      setweight(to_tsvector('pg_catalog.simple',
        coalesce(original_author, '') || ' ' || coalesce(photographer, '') || ' ' ||
        coalesce(archive, '') || ' ' || coalesce(location, '') || ' ' ||
        coalesce(original_date, '') || ' ' || coalesce(publish_date, '')), 'C') ||
      setweight(to_tsvector('pg_catalog.simple', coalesce(description, '')), 'D')
    ) stored;

create index artifacts_search_tsv_idx on public.artifacts using gin (search_tsv);
create index artifacts_search_tsv_vi_idx on public.artifacts using gin (search_tsv_vi);

-- ------------------------------------------------- admin_save_artifact(p)
-- As in 20261220000000_drop_keywords.sql, with the new columns.
create or replace function public.admin_save_artifact(p jsonb)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  r public.artifacts;
  v_id bigint := nullif(p->>'id', '')::bigint;
  v_ids bigint[];
begin
  -- Casts every field (text[], numeric[], enum status...) to the column type
  r := jsonb_populate_record(null::public.artifacts, p);

  -- Lock the row and make sure nobody changed it since the admin loaded it
  if v_id is not null
     and nullif(p->>'expected_updated_at', '') is not null
     and not coalesce((p->>'force')::boolean, false) then
    perform 1 from public.artifacts
      where id = v_id and updated_at = (p->>'expected_updated_at')::timestamptz
      for update;
    if not found and exists (select 1 from public.artifacts where id = v_id) then
      raise exception 'Artifact % was changed by someone else after you opened it', v_id
        using errcode = 'PT409';
    end if;
  end if;

  if v_id is null then
    insert into public.artifacts (
      name, short_description, description, main_image_url,
      supporting_image_urls, original_author, photographer, archive, contributor,
      original_date, publish_date, location, coordinates, colors, status
    ) values (
      r.name, r.short_description, r.description, r.main_image_url,
      r.supporting_image_urls, r.original_author, r.photographer, r.archive, r.contributor,
      r.original_date, r.publish_date, r.location, r.coordinates, r.colors, r.status
    )
    returning id into v_id;
  else
    update public.artifacts set
      name = r.name,
      short_description = r.short_description,
      description = r.description,
      main_image_url = r.main_image_url,
      supporting_image_urls = r.supporting_image_urls,
      original_author = r.original_author,
      photographer = r.photographer,
      archive = r.archive,
      contributor = r.contributor,
      original_date = r.original_date,
      publish_date = r.publish_date,
      location = r.location,
      coordinates = r.coordinates,
      colors = r.colors,
      status = r.status
    where id = v_id;
    if not found then
      raise exception 'Artifact % not found', v_id;
    end if;
  end if;

  if p ? 'category_ids' then
    v_ids := array(select distinct jsonb_array_elements_text(p->'category_ids')::bigint);
    delete from public.artifact_category
      where artifact_id = v_id and category_id <> all (v_ids);
    insert into public.artifact_category (artifact_id, category_id)
      select v_id, c from unnest(v_ids) as c
      where not exists (
        select 1 from public.artifact_category ac
        where ac.artifact_id = v_id and ac.category_id = c
      );
  end if;

  if p ? 'collection_ids' then
    v_ids := array(select distinct jsonb_array_elements_text(p->'collection_ids')::bigint);
    delete from public.artifact_collection
      where artifact_id = v_id and collection_id <> all (v_ids);
    insert into public.artifact_collection (artifact_id, collection_id)
      select v_id, c from unnest(v_ids) as c
      where not exists (
        select 1 from public.artifact_collection ac
        where ac.artifact_id = v_id and ac.collection_id = c
      );
  end if;

  return v_id;
end;
$$;

revoke execute on function public.admin_save_artifact(jsonb) from public, anon, authenticated;
grant execute on function public.admin_save_artifact(jsonb) to service_role;

-- --------------------------------------------------------- public RPCs
-- As in 20261219000000_drop_publish_history.sql; the cards now return
-- original_date instead of artifact_date / author (the return type changes,
-- so the functions are dropped first).
drop function if exists public.search_artifacts(text, text[], bigint[], bigint[], text[], text[], bigint, integer, integer);
drop function if exists public.artifact_cards(bigint[]);

create function public.search_artifacts(
  q text default '',
  keywords text[] default '{}',
  include_cats bigint[] default '{}',
  exclude_cats bigint[] default '{}',
  include_colors text[] default '{}',
  exclude_colors text[] default '{}',
  collection_id bigint default null,
  page integer default 1,
  size integer default 32
)
returns table (
  id bigint,
  name text,
  short_description text,
  main_image_url text,
  original_date text,
  location text,
  colors text[],
  categories bigint[],
  total bigint
)
language plpgsql
stable
security invoker
set search_path = ''
as $$
#variable_conflict use_variable
declare
  v_q text := left(normalize(coalesce(q, ''), nfc), 200);
  v_size integer := least(greatest(coalesce(size, 32), 1), 48);
  v_page integer := least(greatest(coalesce(page, 1), 1), 200);
  v_cats bigint[] := coalesce(include_cats[1:8], '{}');
  v_ex_cats bigint[] := coalesce(exclude_cats[1:8], '{}');
  v_colors integer[] := public.hex_to_rgb(include_colors[1:3]);
  v_ex_colors integer[] := public.hex_to_rgb(exclude_colors[1:3]);
  v_kw tsquery;
  v_vi tsquery;
  v_fold tsquery;
  v_name text;
  v_ids bigint[];
  v_scores real[];
  v_has_q boolean;
begin
  v_vi := public._words_query(v_q, true);
  v_fold := public._words_query(public.f_unaccent(v_q), true);
  v_has_q := v_fold is not null;

  -- Keywords: each one is a full query, any of them may match
  select string_agg(public._words_query(public.f_unaccent(left(k, 40)), false)::text, ' | ')::tsquery
    into v_kw
  from unnest(keywords[1:8]) k
  where public._words_query(public.f_unaccent(left(k, 40)), false) is not null;

  if v_has_q then
    -- 1. Accent-exact, only when the query has accents
    if v_vi is distinct from v_fold then
      select array_agg(a.id), array_agg(pg_catalog.ts_rank(a.search_tsv_vi, v_vi))
        into v_ids, v_scores
      from public.artifacts a
      where a.search_tsv_vi @@ v_vi;
    end if;
    -- 2. Accent-insensitive
    if v_ids is null then
      select array_agg(a.id), array_agg(pg_catalog.ts_rank(a.search_tsv, v_fold))
        into v_ids, v_scores
      from public.artifacts a
      where a.search_tsv @@ v_fold;
    end if;
    -- 3. Typos: names similar to the whole query ("trongg" -> "trống")
    if v_ids is null then
      v_name := lower(public.f_unaccent(v_q));
      select array_agg(a.id), array_agg(extensions.similarity(a.search_name, v_name))
        into v_ids, v_scores
      from public.artifacts a
      where a.search_name operator(extensions.%) v_name;
    end if;
    if v_ids is null then
      return;
    end if;
  end if;

  return query
  with cand as (
    select c.cid, c.score
    from unnest(v_ids, v_scores) as c(cid, score)
  ),
  hits as (
    select
      a.id as aid,
      coalesce(cand.score, 0)
        + case when v_kw is null then 0 else pg_catalog.ts_rank(a.search_tsv, v_kw) end
        -- The name starts with the query: strongest hint of what was meant
        + case when v_has_q and a.search_name like lower(public.f_unaccent(v_q)) || '%' then 1 else 0 end
        as score,
      cd.avg_d as color_dist
    from public.public_artifacts_v p
    join public.artifacts a on a.id = p.id
    left join cand on cand.cid = a.id
    -- Closest color of the artifact to each wanted color, computed once
    left join lateral (
      select max(m.d) as worst_d, avg(m.d) as avg_d
      from (
        select min(public.rgb_distance(ic, ac)) as d
        from unnest(v_colors) ic, unnest(a.colors_rgb) ac
        group by ic
      ) m
    ) cd on cardinality(v_colors) > 0
    where (not v_has_q or cand.cid is not null)
      and (v_kw is null or a.search_tsv @@ v_kw)
      and (collection_id is null or exists (
        select 1 from public.artifact_collection ax
        where ax.artifact_id = a.id and ax.collection_id = collection_id))
      and (cardinality(v_cats) = 0 or (
        select count(distinct ac.category_id) from public.artifact_category ac
        where ac.artifact_id = a.id and ac.category_id = any (v_cats)
      ) = cardinality(array(select distinct unnest(v_cats))))
      and not exists (
        select 1 from public.artifact_category ac
        where ac.artifact_id = a.id and ac.category_id = any (v_ex_cats))
      -- No colors on the artifact: worst_d is null, so it is left out
      and (cardinality(v_colors) = 0 or cd.worst_d <= 100)
      and not exists (
        select 1 from unnest(v_ex_colors) ic, unnest(a.colors_rgb) ac
        where public.rgb_distance(ic, ac) <= 100)
  ),
  ranked as (
    select h.*, count(*) over () as n
    from hits h
    order by
      case when v_has_q or v_kw is not null then h.score end desc nulls last,
      h.color_dist asc nulls last,
      h.aid desc
    limit v_size offset (v_page - 1) * v_size
  )
  select
    a.id,
    a.name,
    a.short_description,
    a.main_image_url,
    a.original_date,
    a.location,
    a.colors::text[],
    array(select ac.category_id::bigint from public.artifact_category ac
          where ac.artifact_id = a.id order by ac.category_id),
    r.n
  from ranked r
  join public.artifacts a on a.id = r.aid
  order by
    case when v_has_q or v_kw is not null then r.score end desc nulls last,
    r.color_dist asc nulls last,
    r.aid desc;
end;
$$;

-- Card data of public artifacts, in the order asked (/saved). At most 200.
create function public.artifact_cards(ids bigint[])
returns table (
  id bigint,
  name text,
  short_description text,
  main_image_url text,
  original_date text,
  location text,
  colors text[],
  categories bigint[]
)
language sql
stable
security invoker
set search_path = ''
as $$
  select
    a.id,
    a.name,
    a.short_description,
    a.main_image_url,
    a.original_date,
    a.location,
    a.colors::text[],
    array(select ac.category_id::bigint from public.artifact_category ac
          where ac.artifact_id = a.id order by ac.category_id)
  from unnest(ids[1:200]) with ordinality as w(wid, ord)
  join public.public_artifacts_v p on p.id = w.wid
  join public.artifacts a on a.id = w.wid
  order by w.ord
$$;

revoke execute on function public.search_artifacts(text, text[], bigint[], bigint[], text[], text[], bigint, integer, integer) from public;
revoke execute on function public.artifact_cards(bigint[]) from public;
grant execute on function public.search_artifacts(text, text[], bigint[], bigint[], text[], text[], bigint, integer, integer) to anon, authenticated, service_role;
grant execute on function public.artifact_cards(bigint[]) to anon, authenticated, service_role;
