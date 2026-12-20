# Hàm Anh Các: quy tắc làm việc trong repo này

Đây là các quy tắc do helitoo, chủ repo, đặt ra cho mọi thay đổi. Các coding agent (Claude Code, Qwen Code, Cursor và các công cụ khác) đọc file này trước khi chạm vào code, và người đóng góp là con người cũng làm theo cùng các bước. Agent làm việc thay mặt người đóng góp đang chạy nó: chính người đóng góp đó sở hữu nhánh và PR, và là người trả lời review.

## Về dự án

- Một kho lưu trữ số các hiện vật văn hóa và lịch sử Việt Nam. Tên và mô tả hiện vật luôn bằng tiếng Việt.
- Dữ liệu lưu trong Supabase (Postgres). Hệ thống có hai phần:
  - **Site công khai:** HTML tĩnh trên Cloudflare Pages, sinh ra bởi `site/` (`npm run site:build`). Chỉ có tiếng Việt (`site/shims/lang.ts`). Tìm kiếm, Đã lưu và Ngẫu nhiên gọi RPC công khai của Supabase từ trình duyệt.
  - **App Next.js 16 (App Router)** trên gói miễn phí của Vercel (`app.haccollection.com`, trước đây `btvh.vercel.app`): chỉ còn `/admin` và `/api/*`. Mọi URL công khai cũ chuyển hướng 301 sang site tĩnh (`next.config.ts`).
- README giải thích các tầng cache và thuật toán tìm kiếm. `docs/van-hanh.md` là hướng dẫn vận hành (phát hành, deploy, secret, hạn mức, sự cố). `site/README.md` mô tả bộ sinh site.
- Trang web không gọi LLM nào. `/api/mcp` là một máy chủ MCP công khai, chỉ đọc (`lib/mcp/`): agent của người truy cập tự suy luận, còn máy chủ chỉ tra cứu và trả về các liên kết trang để trích dẫn.
- Thư viện tham khảo gồm khoảng 60% tiếng Pháp và 40% tiếng Việt. Chữ Hán chỉ xuất hiện như chú thích phụ, không bao giờ là ngôn ngữ chính của một cuốn sách. Mọi tính năng xử lý văn bản (tìm kiếm, OCR, chuẩn hóa) phải hoạt động với tiếng Pháp và với tiếng Việt gõ có dấu hoặc không dấu.

## Lệnh

```bash
npm run dev         # admin và API cục bộ, cần file .env (xem "Getting Started" trong README)
npm run build       # phải chạy thành công trước khi mở PR
npm run lint
npm run site:build  # site tĩnh vào site-out/; chạy khi đổi site/, components/ hoặc dữ liệu mà site dùng
```

Merge vào `main` không tự triển khai. helitoo chạy bằng tay, trên nhánh `main`, ở tab Actions:

- **Publish site (Cloudflare Pages)** (`.github/workflows/publish.yml`): build site tĩnh từ dữ liệu hiện tại, deploy lên Cloudflare Pages, rồi gọi `POST /api/admin/revalidate` để làm mới cache của MCP và `/api/*`. Dùng sau khi sửa dữ liệu trong `/admin` hoặc đổi giao diện site.
- **Deploy (main) to Vercel Production** (`.github/workflows/deploy.yml`): dùng khi đổi admin, MCP hoặc API.

Không bao giờ push trực tiếp lên `main`. Mọi thay đổi đều đi qua PR.

## Khi sửa một thứ thì phải xem những gì kéo theo

Trước khi sửa một hàm, component, route, bảng, cột, kiểu dữ liệu, biến môi trường, khóa dịch hoặc tool MCP, hãy lập một đồ thị phụ thuộc sơ bộ (không cần công cụ phức tạp):

1. Tìm mọi nơi dùng nó: import, lời gọi, route gọi tới, component render ra, và các file cấu hình liên quan. Dùng tìm kiếm trong repo theo tên, không đoán.
2. Với dữ liệu: kiểm tra mọi nơi đọc hoặc ghi cột đó, gồm `/admin`, `app/api/*`, `lib/exportData/` (CSV, TXT), `/api/export`, `lib/mcp/` và các trang hiển thị. Nếu đổi schema, thêm migration trong `supabase/migrations/` và kiểm tra RLS còn đúng.
3. Với giao diện: site tĩnh dùng `site/views`, `site/components` và một phần `components/`, render bằng `site/build.tsx` với `site/shims/` thay cho `next/*`. Kiểm tra chuỗi trong `lib/messages/` (site chỉ render `vi.json`; các file ngôn ngữ khác vẫn còn trong repo), metadata, sitemap và `llms*.txt` do `site/build.tsx` sinh ra, và các trang dùng chung component đó. Chạy `npm run site:build` để chắc build vẫn qua.
4. Với cache: site tĩnh chỉ đổi khi chạy workflow Publish. Phía Vercel, Data Cache (`lib/serverArtifacts.ts`, tag `artifacts` / `collections`) phục vụ MCP, `/api/artifacts`, `/api/export`, và được làm mới ở bước cuối của workflow Publish. Xác định dữ liệu bạn đổi nằm ở tầng nào và mỗi lần làm mới tốn bao nhiêu lần ghi.
5. Với MCP: nếu đổi đầu ra của tool, kiểm tra agent bên ngoài có còn dùng đúng trường (đặc biệt là `url` để trích dẫn) không.
6. Với tài liệu: xem mục "Tài liệu đi cùng code" bên dưới.
7. Cập nhật tất cả các nơi này trong cùng một PR. Liệt kê chúng trong mô tả PR, ở phần mô tả ngắn, để helitoo review được mà không cần tự tìm lại.
8. Nếu danh sách phụ thuộc lớn hơn phạm vi yêu cầu, hoặc sửa xong sẽ ảnh hưởng dữ liệu thật hay người dùng đang dùng, dừng lại và hỏi helitoo trước khi làm tiếp.

## Tài liệu đi cùng code

Mỗi thay đổi code phải cập nhật tài liệu mô tả nó **trong cùng PR**. Tài liệu sai còn hại hơn không có: agent và người đóng góp đọc tài liệu trước khi đọc code, và sẽ làm theo cái đã cũ.

| Bạn đổi                                                               | Cập nhật               |
| --------------------------------------------------------------------- | ---------------------- |
| Kiến trúc, cache, tìm kiếm, biến môi trường, tool MCP                 | `README.md`            |
| Workflow, secret, cách phát hành hoặc deploy, hạn mức, lỗi thường gặp | `docs/van-hanh.md`     |
| Bộ sinh site (`site/`), shim, đầu ra build                            | `site/README.md`       |
| Quy tắc làm việc, cấu trúc dự án, lệnh                                | `CLAUDE.md` (file này) |
| Comment đầu file hoặc đầu hàm nói về hành vi bạn vừa đổi              | Chính comment đó       |

Trước khi mở PR, tìm trong repo theo tên thứ bạn đổi (route, biến, workflow, nút, bảng) để bắt các chỗ tài liệu còn nhắc tới nó. Nếu không tài liệu nào cần đổi, ghi một dòng "Tài liệu: không đổi, vì …" trong mô tả PR.

## Mỗi PR

1. Làm việc trên nhánh riêng, mỗi PR chỉ một chủ đề.
2. Ước tính bốn giới hạn bên dưới cho tính năng.
3. Điền mô tả PR theo `.github/pull_request_template.md`:
   - Mô tả ngắn: đã thay đổi gì và vì sao.
   - Sơ đồ ca sử dụng: ai dùng tính năng (khách truy cập, quản trị viên, một agent qua MCP, người đóng góp...) và để làm gì.
   - Sơ đồ tuần tự của toàn bộ luồng, từ đầu đến cuối: người dùng, trình duyệt, route Next.js, cache, Supabase hoặc dịch vụ bên ngoài, rồi trả về.
   - Bảng bốn giới hạn, với ước tính của bạn và cách bạn tính ra.
4. Vẽ cả hai sơ đồ bằng Mermaid ngay trong mô tả PR để GitHub hiển thị. Mermaid không có kiểu sơ đồ ca sử dụng, nên dùng `flowchart`: các tác nhân nằm ngoài, các ca sử dụng là node bo tròn nằm trong một `subgraph` được đặt tên theo hệ thống.
5. helitoo review mọi PR bằng tay, không dùng AI. Sơ đồ và mô tả phải đủ để hiểu thay đổi mà không cần chạy thử. Tác giả không bao giờ tự merge PR của mình.

## Bốn giới hạn

Một tính năng phải giữ dưới một nửa mỗi hạn mức miễn phí:

| Chỉ số                   | Đo cái gì                                               | Hạn mức miễn phí | Giới hạn cho mỗi tính năng |
| ------------------------ | ------------------------------------------------------- | ---------------- | -------------------------- |
| Fluid Active CPU         | Tổng thời gian CPU của Vercel Functions chạy trên Fluid | 4 giờ/tháng      | dưới 2 giờ/tháng           |
| Ghi (ISR)                | Write Unit dùng để lưu dữ liệu ISR mới                  | 200K/tháng       | dưới 100K/tháng            |
| Dung lượng cơ sở dữ liệu | Kích thước Postgres trên Supabase                       | 500 MB           | dưới 250 MB                |
| Dung lượng tệp           | Các tệp đã lưu                                          | 1 GB             | dưới 500 MB                |

Nếu một tính năng không đáp ứng được cả bốn, hoặc phát sinh bất kỳ mối lo nào khác (chi phí, quyền dữ liệu, bảo mật, dịch vụ trả phí), hãy dừng lại và báo cho helitoo trước khi làm tiếp.

Cách ước tính:

- **CPU:** thời gian CPU mỗi lần gọi × số lần gọi mỗi tháng. Các route có `force-dynamic` (`/api/mcp`, `/api/random`, `/api/contribute`, `/api/admin/*`) chạy ở mọi yêu cầu. Số liệu thực tế nằm trong mục Usage trên bảng điều khiển Vercel.
- **Ghi ISR:** trang công khai không còn trên Vercel, nên số ghi chỉ đến từ Data Cache của API: mỗi mục `unstable_cache` được nạp lại tính là một lần ghi. Hiện tại khoảng 25 mục mỗi lần làm mới (mỗi lần Publish, cộng một lần hết hạn mỗi tuần, `DATA_REVALIDATE_SECONDS = 604800`). Không rút ngắn thời hạn này nếu không có lý do.
- **Cơ sở dữ liệu:** đo bằng `select pg_size_pretty(pg_total_relation_size('public.<table>'));` trên dữ liệu mẫu, rồi quy đổi theo số dòng dự kiến. Index cũng được tính.
- **Tệp:** repo chỉ lưu URL ảnh, không lưu file nhị phân. Tính năng nào lưu tệp (ảnh, PDF, bản quét) phải nêu rõ tệp được lưu ở đâu và tổng dung lượng chiếm dụng. Tính năng nào thêm trang vào site tĩnh phải nêu số file thêm ra: Cloudflare Pages Free cho tối đa 20.000 file, build cảnh báo ở 18.000 và dừng ở 19.500.

## Đã có trong code, hãy giữ nguyên như vậy

- Các thao tác đọc công khai dùng publishable key. RLS chỉ cho phép `SELECT`, và chỉ với hiện vật có `status = 'ACTIVE'`. Secret key (`SUPABASE_SECRET_KEY`) chỉ được dùng trong `app/api/admin/*` và `app/api/contribute`.
- Biến môi trường chứa khóa không có tiền tố `NEXT_PUBLIC_`. Không bao giờ commit file `.env`.
- Các lần lưu trong `/admin` chỉ ghi vào Supabase, không revalidate gì. Chỉ workflow Publish làm mới, một lần cho cả đợt: deploy site tĩnh trước, rồi mới làm mới cache API, để mọi `url` mà MCP trả về đều đã có trang.
- `POST /api/admin/revalidate` chỉ nhận `Authorization: Bearer <REVALIDATE_SECRET>` (secret GitHub và biến Vercel cùng giá trị), không nhận phiên đăng nhập admin.
- Máy chủ MCP chỉ đọc và bị giới hạn tốc độ theo IP (`MCP_IP_PER_MINUTE`). Mỗi kết quả đều có `url` để trích dẫn.
- Thay đổi schema đặt trong một file dưới `supabase/migrations/`.

## Skills

`.claude/skills/` chứa hai skill `supabase` và `supabase-postgres-best-practices`. Dùng chúng cho migration, RLS và index.
