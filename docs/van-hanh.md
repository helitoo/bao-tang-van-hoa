# Vận hành Hàm Anh Các

Hệ thống có hai phần:

| Phần           | Ở đâu                                                               | Gồm gì                                                                                                                                                                                           | Cập nhật bằng                                   |
| -------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------- |
| Site công khai | Cloudflare Pages (`haccollection.com`; `ham-anh-cac.pages.dev`)     | HTML tĩnh: mỗi hiện vật một trang, bộ sưu tập, tìm kiếm, bản đồ…                                                                                                                                 | Workflow **Publish site (Cloudflare Pages)**    |
| App Next       | Vercel (`app.haccollection.com`; `btvh.vercel.app`)                 | Chỉ `/admin` và `/api/*` (MCP, `/api/artifacts`, `/api/export`, `/api/contribute`). Mọi URL công khai cũ (`/`, `/vi/...`, `/en/...`, `sitemap.xml`, `llms*.txt`) chuyển hướng 301 sang site tĩnh | Workflow **Deploy (main) to Vercel Production** |

Dữ liệu nằm trong Supabase. Tìm kiếm, Đã lưu và Ngẫu nhiên trên site tĩnh gọi thẳng các RPC công khai của Supabase (`search_artifacts`, `artifact_cards`, `random_artifact_id`) bằng publishable key.

Địa chỉ site tĩnh do biến repo `SITE_URL` (GitHub, cho build) và biến môi trường `SITE_URL` (Vercel, cho redirect và CORS) quyết định. Hai giá trị phải giống nhau, hiện là `https://haccollection.com`. Nếu biến GitHub để trống, build dùng `https://ham-anh-cac.pages.dev` và gắn `noindex`.

Địa chỉ app Vercel do biến repo `API_URL` quyết định, mặc định `https://app.haccollection.com`. Site tĩnh dùng nó cho form Đóng góp, nút tải dữ liệu và link MCP; workflow Publish dùng nó để gọi `/api/admin/revalidate`. `btvh.vercel.app` vẫn chạy song song, để connector MCP cũ không hỏng.

### Domain

DNS của `haccollection.com` do Cloudflare quản lý (nameserver đặt ở iNet, nơi mua domain).

| Bản ghi | Trỏ tới | Ghi chú |
| --- | --- | --- |
| `haccollection.com`, `www` | Project Pages, thêm ở Pages, Custom domains | Redirect Rule chuyển `www` về domain gốc (301, giữ query string) |
| `app` (CNAME) | Giá trị Vercel đưa ở Project, Settings, Domains | **DNS only** (đám mây xám) để Vercel tự cấp SSL |

## Sửa dữ liệu và phát hành

1. Sửa hiện vật hoặc bộ sưu tập trong `/admin`. Lưu xong, chỉ Supabase thay đổi: site tĩnh, MCP và `/api/*` **chưa** thấy gì.
2. Khi đã sửa xong một đợt: vào GitHub, tab **Actions**, chọn **Publish site (Cloudflare Pages)**, bấm **Run workflow** trên nhánh `main` (link **Publish site ↗** trên thanh admin mở thẳng trang này). Mất vài phút.
3. Workflow build lại toàn bộ site. Trang không đổi cho ra đúng file cũ, nên Cloudflare chỉ tải lên các file có nội dung mới. Log bước Deploy có dòng kiểu `Uploaded 12 files (1242 already uploaded)`.
4. Bước cuối **Refresh API cache (Vercel)** gọi `POST /api/admin/revalidate` để MCP, `/api/artifacts`, `/api/export` đọc dữ liệu mới. Bước này chạy sau khi deploy xong, nên link mà MCP trả về đã có trang.

Lưu ý: tìm kiếm trên site tĩnh gọi RPC của Supabase, tức là đọc database trực tiếp. Một hiện vật vừa được bật ACTIVE có thể hiện trong kết quả trước khi trang của nó có, và link sẽ trỏ tới trang 404 cho tới lần Publish kế tiếp. MCP cũng có thể gặp chuyện này khi cache của nó nạp lại (lần gọi đầu sau Publish, hoặc khi hết hạn 1 tuần). Vì vậy hãy Publish sau mỗi đợt sửa.

## Deploy code

- **Đổi giao diện site** (`site/`, `components/`, `app/[locale]/**` mà `site/views` dùng tới): merge PR, rồi chạy **Publish site**. Các trang có HTML khác sẽ được tải lên lại.
- **Đổi admin, MCP hoặc API:** merge PR, rồi chạy **Deploy (main) to Vercel Production**.
- **Đổi schema** (`supabase/migrations/`): merge PR, chạy `supabase migration list --remote` để chắc chỉ còn migration mới đang chờ, rồi `supabase db push`. Sau đó mới Deploy Vercel và Publish. Migration xóa cột cũ thì đặt trong một PR riêng và chỉ push sau khi Deploy và Publish xong, vì code cũ còn đọc các cột đó (ví dụ `20261220000000_drop_keywords.sql`, `20261222000001_drop_author_date.sql`).
- Không cần làm gì thêm: workflow **Keep Supabase awake** tự gọi Supabase mỗi thứ Hai, để project Free không bị tạm dừng sau 7 ngày không có truy vấn.

## Quay lại bản trước

- **Site:** Cloudflare Dashboard → Workers & Pages → project → **Deployments** → chọn bản cũ → **Rollback to this deployment**. Lần Publish sau sẽ build lại từ dữ liệu hiện tại như bình thường.
- **Vercel:** Deployments → chọn bản cũ → **Promote to Production**.

## Cấu hình

GitHub, Settings, Secrets and variables, Actions:

| Tên                                        | Loại               | Dùng cho                                                                                                          |
| ------------------------------------------ | ------------------ | ----------------------------------------------------------------------------------------------------------------- |
| `CLOUDFLARE_API_TOKEN`                     | secret             | Token quyền Account, Cloudflare Pages: Edit                                                                       |
| `CLOUDFLARE_ACCOUNT_ID`                    | secret             |                                                                                                                   |
| `SUPABASE_URL`, `SUPABASE_PUBLISHABLE_KEY` | secret             | Build đọc dữ liệu. Key cũng được nhúng vào JS của site, việc này an toàn vì RLS chỉ cho đọc                       |
| `CLOUDFLARE_PAGES_PROJECT`                 | variable, tùy chọn | Tên project Pages, mặc định `ham-anh-cac`                                                                         |
| `SITE_URL`                                 | variable           | Địa chỉ site tĩnh, `https://haccollection.com`. Để trống thì build gắn `noindex` (chỉ dùng cho bản thử) |
| `API_URL`                                  | variable, tùy chọn | App Vercel, mặc định `https://app.haccollection.com`                                                                |
| `REVALIDATE_SECRET`                        | secret             | Chuỗi ngẫu nhiên (16+ ký tự), bước làm mới cache API. Phải trùng biến môi trường `REVALIDATE_SECRET` trên Vercel  |

Vercel, Settings, Environment Variables (Production): `SUPABASE_URL`, `SUPABASE_PUBLISHABLE_KEY`, `SUPABASE_SECRET_KEY`, `ADMIN_SESSION_SECRET`, `REVALIDATE_SECRET`, `SITE_URL`, `NEXT_PUBLIC_SITE_URL`. Đổi biến xong phải deploy lại Vercel.

## Theo dõi hạn mức (mỗi tháng)

- **Cloudflare Pages Free:** tối đa 20.000 file, 25 MiB mỗi file, 500 lần deploy mỗi tháng.
  - Dòng cuối của bước Build in số file và file lớn nhất.
  - Build cảnh báo khi vượt 18.000 file và dừng ở 19.500.
  - Số file khoảng bằng số hiện vật + số trang bộ sưu tập + khoảng 100.
- **Supabase:** egress dưới 2,5 GB, database dưới 250 MB (Dashboard → Usage). Mỗi lần Publish đọc khoảng 2 MB; mỗi lượt tìm kiếm vài KB.
- **Vercel:** Fluid Active CPU dưới 2 giờ. ISR writes chỉ còn từ Data Cache của API: khoảng 25 lần ghi mỗi lần Publish, cộng một lần hết hạn mỗi tuần.

## Xử lý sự cố

| Triệu chứng                                                                     | Nguyên nhân thường gặp                                                                            | Cách xử lý                                                                                                                 |
| ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| Publish lỗi ở bước Build: "Supabase returned no artifacts"                      | Supabase bị tạm dừng hoặc không kết nối được                                                      | Supabase Dashboard → Restore project, rồi chạy lại                                                                         |
| Publish lỗi ở bước Deploy: "Authentication error"                               | Token Cloudflare sai hoặc hết hạn                                                                 | Tạo token mới, cập nhật `CLOUDFLARE_API_TOKEN`                                                                             |
| Build dừng vì quá 19.500 file                                                   | Số hiện vật tăng                                                                                  | Báo helitoo để chọn: gói trả phí (100.000 file) hoặc chia project                                                          |
| Tìm kiếm, Đã lưu, admin, MCP đều lỗi                                            | Supabase bị tạm dừng                                                                              | Restore project. Kiểm tra workflow **Keep Supabase awake** còn chạy (GitHub tắt cron của repo không hoạt động sau 60 ngày) |
| Hiện vật mới chưa có trang                                                      | Chưa Publish, hoặc hiện vật chưa đủ điều kiện công khai (ACTIVE, có tên, ảnh, ít nhất 1 danh mục) | Kiểm tra các trường, rồi Publish                                                                                           |
| Publish lỗi ở bước Refresh API cache: "Thiếu secret REVALIDATE_SECRET" hoặc 401 | Secret GitHub chưa có, hoặc khác biến trên Vercel                                                 | Đặt cùng một giá trị ở cả hai nơi (Vercel thì deploy lại), rồi chạy lại workflow. Site đã lên rồi, chỉ MCP còn dữ liệu cũ  |
| Form Đóng góp trên site tĩnh báo lỗi CORS                                       | `SITE_URL` trên Vercel khác địa chỉ thật của site                                                 | Sửa biến `SITE_URL` trên Vercel rồi deploy lại Vercel                                                                      |

## Chạy cục bộ

```bash
npm run dev                                     # app Next (admin, API), cần .env
npm run site:build                              # site tĩnh vào site-out/
npm run site:build -- --verify-related          # kiểm "hiện vật liên quan"
npm run site:build -- --synthetic 18000         # đo thời gian và số file ở quy mô lớn
npx wrangler pages dev site-out                 # xem site-out/ như trên Cloudflare
```

Chi tiết về bộ sinh site nằm trong `site/README.md`.
