# site/: bộ sinh site tĩnh

Đọc Supabase một lần, render mọi trang công khai ra HTML trong `site-out/`, rồi workflow **Publish site (Cloudflare Pages)** (`.github/workflows/publish.yml`) đẩy lên bằng `wrangler pages deploy site-out` và làm mới cache API trên Vercel. Cách vận hành: [docs/van-hanh.md](../docs/van-hanh.md).

```bash
npm run site:build                              # build vào site-out/, cần SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY (.env)
npm run site:build -- --verify-related          # so "hiện vật liên quan" với getRelatedArtifactsServer
npm run site:build -- --synthetic 18000         # nhân bản dữ liệu để đo thời gian và số file
SITE_OUT=../out npm run site:build              # thư mục ra khác
```

Biến môi trường:

| Biến       | Ý nghĩa                                                      | Mặc định                    |
| ---------- | ------------------------------------------------------------ | --------------------------- |
| `SITE_URL` | Địa chỉ site tĩnh (canonical, sitemap, OG)                   | `NEXT_PUBLIC_SITE_URL`      |
| `API_URL`  | App Next trên Vercel (MCP, `/api/export`, `/api/contribute`) | `https://app.haccollection.com` |

## Cách chạy

1. `run.mjs`:
   - Dùng esbuild đóng gói JS trình duyệt (`client.tsx`, mỗi loại trang một chunk) và CSS Tailwind (`app/globals.css`) vào `site-out/assets/`.
   - Đóng gói `build.tsx` cho Node rồi chạy.
2. `build.tsx`:
   - Đọc dữ liệu qua `lib/serverArtifacts.ts`.
   - Render từng trang bằng `react-dom/server`.
   - Nhúng props dưới dạng JSON để `client.tsx` hydrate lại cùng cây component.
   - Ghi sitemap, `robots.txt`, `llms*.txt`, `data/map.json`, `_headers`, `_redirects`, `404.html` và các file trong `public/` (trừ `public/admin`).
3. **Đầu ra xác định:** không có thời điểm build trong file, nên trang không đổi sẽ ra đúng các byte cũ. Cloudflare chỉ tải lên những file có hash mới, vì vậy không cần lưu lịch sử phát hành trong DB.

`shims/` thay các module `next/*` khi build ngoài Next:

- `next/link` thành `<a>`, và bỏ tiền tố `/vi`.
- `next/navigation` đọc từ `window.location`.
- `@/lib/lang` chỉ còn tiếng Việt.

Tìm kiếm (`components/search/Search.tsx`), Đã lưu (`components/Saved.tsx`) và nút Ngẫu nhiên (`components/RandomArtifactButton.tsx`) gọi các RPC `search_artifacts`, `artifact_cards`, `random_artifact_id` của Supabase bằng publishable key.

`views/` là các trang, nhận dữ liệu qua props; `components/` là các component riêng của site (trang hiện vật, tìm kiếm, bản đồ…). App Next trên Vercel không còn trang công khai nào.

## Giới hạn được kiểm tra khi build

- Quá 18.000 file thì cảnh báo, quá 19.500 file thì dừng (Cloudflare Pages Free cho 20.000).
- File lớn hơn 25 MiB thì dừng.
- Supabase không trả về hiện vật nào thì dừng, để không bao giờ phát hành một site rỗng.
