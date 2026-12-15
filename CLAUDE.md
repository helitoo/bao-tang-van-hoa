# Hàm Anh Các: hướng dẫn cho người và agent làm việc trong repo

File này ghi các quy định của chủ repo (anh Bảo) cho mọi thay đổi. Agent (Claude Code, Qwen Code, Cursor...) đọc file này trước khi sửa code. Người đóng góp cũng làm theo các bước dưới đây.

## Dự án

- Kho số hóa hiện vật văn hóa, lịch sử Việt Nam. Site: https://btvh.vercel.app, 6 ngôn ngữ giao diện (vi, en, fr, zh, ja, ko). Tên, mô tả hiện vật luôn bằng tiếng Việt.
- Next.js 16 (App Router), dữ liệu ở Supabase (Postgres), deploy trên Vercel gói miễn phí. Chi tiết cache và thuật toán tìm kiếm có trong README.
- Site không gọi LLM. `/api/mcp` là MCP server công khai, chỉ đọc (`lib/mcp/`): agent của người dùng tự suy luận, server chỉ tra cứu và trả link để dẫn nguồn.
- Tài liệu tham khảo của dự án: khoảng 60% tiếng Pháp, 40% tiếng Việt. Chữ Hán chỉ xuất hiện như phụ chú đi kèm. Tính năng xử lý văn bản (tìm kiếm, OCR, chuẩn hóa) cần chạy được với tiếng Pháp và tiếng Việt có hoặc không dấu. Chữ Hán không phải ngôn ngữ chính của một cuốn sách.

## Lệnh thường dùng

```bash
npm run dev     # chạy local, cần file .env (xem README, mục Getting Started)
npm run build   # phải chạy qua trước khi mở PR
npm run lint
```

Push hoặc merge vào `main` sẽ tự deploy lên production (`.github/workflows/deploy.yml`). Không push thẳng vào `main`. Mọi thay đổi đi qua PR.

## Quy trình cho mỗi PR

1. Làm trên nhánh riêng, mỗi PR một việc.
2. Ước lượng 4 hạn mức ở mục dưới cho tính năng mới.
3. Mô tả PR theo mẫu `.github/pull_request_template.md`, gồm:
   - Mô tả ngắn: thay đổi gì, vì sao.
   - Sơ đồ use case: ai (khách xem, admin, agent qua MCP, người đóng góp...) dùng tính năng vào việc gì.
   - Sơ đồ sequence: luồng end-to-end, từ người dùng qua trình duyệt, route của Next.js, cache, đến Supabase hoặc dịch vụ ngoài và quay lại.
   - Bảng 4 hạn mức với con số ước lượng và cách tính.
4. Vẽ sơ đồ bằng Mermaid ngay trong mô tả PR để GitHub hiển thị được. Mermaid không có kiểu use case riêng, nên dùng `flowchart`: tác nhân ở ngoài, use case là nút bo tròn trong một `subgraph` mang tên hệ thống.
5. Anh Bảo review thủ công, không dùng AI. Sơ đồ và mô tả phải đủ để đọc hiểu PR mà không cần chạy code. Người mở PR không tự merge.

## 4 hạn mức bắt buộc

Mỗi tính năng phải dùng dưới một nửa hạn mức miễn phí:

| Chỉ số | Ý nghĩa | Hạn mức miễn phí | Mức tối đa cho một tính năng |
| --- | --- | --- | --- |
| Fluid Active CPU | Tổng thời gian CPU của Vercel Functions chạy trên Fluid | 4 giờ/tháng | dưới 2 giờ/tháng |
| Writes (ISR) | Số Write Unit dùng để lưu dữ liệu ISR mới | 200K/tháng | dưới 100K/tháng |
| Database storage | Dung lượng Postgres trên Supabase | 500 MB | dưới 250 MB |
| File storage | Dung lượng file lưu trữ | 1 GB | dưới 500 MB |

Nếu tính năng không đáp ứng được một trong bốn mức trên, hoặc có vấn đề khác (chi phí, bản quyền dữ liệu, bảo mật, dịch vụ trả phí), dừng lại và báo anh Bảo trước khi làm tiếp.

Cách ước lượng:

- **CPU:** thời gian CPU mỗi lần gọi × số lần gọi mỗi tháng. Route có `force-dynamic` (`/api/mcp`, `/api/random`, `/api/contribute`, `/api/admin/*`) chạy mỗi request. Số thật xem ở Vercel, mục Usage.
- **ISR Writes:** mỗi lần trang được render lại và lưu (hết `revalidate`, hoặc gọi `revalidateTag`) là một lần ghi, nhân với số locale và số trang bị ảnh hưởng. Cache hiện là 1 ngày (`revalidate = 86400`); không giảm mức này nếu không có lý do.
- **Database:** đo bằng `select pg_size_pretty(pg_total_relation_size('public.<bảng>'));` trên dữ liệu mẫu, rồi nhân theo số dòng dự kiến. Tính cả index.
- **File:** repo hiện chỉ lưu URL ảnh, không lưu file nhị phân. Tính năng nào lưu file (ảnh, PDF, bản scan) phải ghi rõ lưu ở đâu và tổng dung lượng.

## Những điều đã có trong code, giữ nguyên

- Đọc dữ liệu công khai bằng publishable key; RLS chỉ cho `SELECT` hiện vật `status = 'ACTIVE'`. Secret key (`SUPABASE_SECRET_KEY`) chỉ dùng trong `app/api/admin/*` và `app/api/contribute`.
- Biến môi trường chứa khóa không có tiền tố `NEXT_PUBLIC_`. Không commit file `.env`.
- Lưu ở `/admin` không revalidate từng lần; nút Publish revalidate một lần cho cả lô. Link thẻ dùng `prefetch={false}`. Hai điều này giữ số ISR Writes thấp.
- MCP server chỉ đọc, có giới hạn số lần gọi theo IP (`MCP_IP_PER_MINUTE`). Kết quả luôn kèm `url` để dẫn nguồn.
- Thay đổi schema đi qua file trong `supabase/migrations/`.

## Kỹ năng có sẵn

`.claude/skills/` có skill `supabase` và `supabase-postgres-best-practices`. Dùng khi viết migration, RLS, index.
