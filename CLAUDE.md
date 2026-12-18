# Hàm Anh Các: quy tắc làm việc trong repo này

Đây là các quy tắc do helitoo, chủ repo, đặt ra cho mọi thay đổi. Các coding agent (Claude Code, Qwen Code, Cursor và các công cụ khác) đọc file này trước khi chạm vào code, và người đóng góp là con người cũng làm theo cùng các bước. Agent làm việc thay mặt người đóng góp đang chạy nó: chính người đóng góp đó sở hữu nhánh và PR, và là người trả lời review.

## Về dự án

- Một kho lưu trữ số các hiện vật văn hóa và lịch sử Việt Nam, đang chạy tại https://btvh.vercel.app. Giao diện có 6 ngôn ngữ (vi, en, fr, zh, ja, ko). Tên và mô tả hiện vật luôn bằng tiếng Việt.
- Next.js 16 (App Router), dữ liệu lưu trong Supabase (Postgres), triển khai trên gói miễn phí của Vercel. README giải thích các tầng cache và thuật toán tìm kiếm.
- Trang web không gọi LLM nào. `/api/mcp` là một máy chủ MCP công khai, chỉ đọc (`lib/mcp/`): agent của người truy cập tự suy luận, còn máy chủ chỉ tra cứu và trả về các liên kết trang để trích dẫn.
- Thư viện tham khảo gồm khoảng 60% tiếng Pháp và 40% tiếng Việt. Chữ Hán chỉ xuất hiện như chú thích phụ, không bao giờ là ngôn ngữ chính của một cuốn sách. Mọi tính năng xử lý văn bản (tìm kiếm, OCR, chuẩn hóa) phải hoạt động với tiếng Pháp và với tiếng Việt gõ có dấu hoặc không dấu.

## Lệnh

```bash
npm run dev     # máy chủ cục bộ, cần file .env (xem "Getting Started" trong README)
npm run build   # phải chạy thành công trước khi mở PR
npm run lint
npm run mcp:check   # khi sửa lib/mcp/, lib/references.ts hoặc scripts/mcp/; không cần .env
npm run books:check # khi sửa scripts/books/ hoặc migration books; BOOKS_PG trỏ tới Postgres thử thì chạy cả phần SQL
```

Merge vào `main` không tự triển khai. helitoo triển khai lên production bằng tay: tab Actions, workflow "Deploy (main) to Vercel Production", nút "Run workflow" trên nhánh `main` (`.github/workflows/deploy.yml`). Không bao giờ push trực tiếp lên `main`. Mọi thay đổi đều đi qua PR.

## Khi sửa một thứ thì phải xem những gì kéo theo

Trước khi sửa một hàm, component, route, bảng, cột, kiểu dữ liệu, biến môi trường, khóa dịch hoặc tool MCP, hãy lập một đồ thị phụ thuộc sơ bộ (không cần công cụ phức tạp):

1. Tìm mọi nơi dùng nó: import, lời gọi, route gọi tới, component render ra, và các file cấu hình liên quan. Dùng tìm kiếm trong repo theo tên, không đoán.
2. Với dữ liệu: kiểm tra mọi nơi đọc hoặc ghi cột đó, gồm `/admin`, `app/api/*`, `lib/exportData/` (CSV, TXT), `/api/export`, `lib/mcp/` và các trang hiển thị. Nếu đổi schema, thêm migration trong `supabase/migrations/` và kiểm tra RLS còn đúng.
3. Với giao diện: kiểm tra chuỗi dịch ở cả 6 ngôn ngữ (vi, en, fr, zh, ja, ko), metadata, sitemap và các trang dùng chung component đó.
4. Với cache: xác định trang nào dùng dữ liệu này, có `revalidate` hay `revalidateTag` nào cần gọi, và việc đó ảnh hưởng bao nhiêu lần ghi ISR.
5. Với MCP: nếu đổi đầu ra của tool, kiểm tra agent bên ngoài có còn dùng đúng trường (đặc biệt là `url` để trích dẫn) không.
6. Cập nhật tất cả các nơi này trong cùng một PR. Liệt kê chúng trong mô tả PR, ở phần mô tả ngắn, để helitoo review được mà không cần tự tìm lại.
7. Nếu danh sách phụ thuộc lớn hơn phạm vi yêu cầu, hoặc sửa xong sẽ ảnh hưởng dữ liệu thật hay người dùng đang dùng, dừng lại và hỏi helitoo trước khi làm tiếp.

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

| Chỉ số | Đo cái gì | Hạn mức miễn phí | Giới hạn cho mỗi tính năng |
| --- | --- | --- | --- |
| Fluid Active CPU | Tổng thời gian CPU của Vercel Functions chạy trên Fluid | 4 giờ/tháng | dưới 2 giờ/tháng |
| Ghi (ISR) | Write Unit dùng để lưu dữ liệu ISR mới | 200K/tháng | dưới 100K/tháng |
| Dung lượng cơ sở dữ liệu | Kích thước Postgres trên Supabase | 500 MB | dưới 250 MB |
| Dung lượng tệp | Các tệp đã lưu | 1 GB | dưới 500 MB |

Nếu một tính năng không đáp ứng được cả bốn, hoặc phát sinh bất kỳ mối lo nào khác (chi phí, quyền dữ liệu, bảo mật, dịch vụ trả phí), hãy dừng lại và báo cho helitoo trước khi làm tiếp.

Cách ước tính:

- **CPU:** thời gian CPU mỗi lần gọi × số lần gọi mỗi tháng. Các route có `force-dynamic` (`/api/mcp`, `/api/random`, `/api/contribute`, `/api/admin/*`) chạy ở mọi yêu cầu. Số liệu thực tế nằm trong mục Usage trên bảng điều khiển Vercel.
- **Ghi ISR:** mỗi lần một trang được render và lưu lại (khi `revalidate` hết hạn, hoặc khi gọi `revalidateTag`) tính là một lần ghi, nhân với số ngôn ngữ và số trang bị ảnh hưởng. Trang được cache một tuần (`revalidate = 604800`); không rút ngắn con số này nếu không có lý do.
- **Cơ sở dữ liệu:** đo bằng `select pg_size_pretty(pg_total_relation_size('public.<table>'));` trên dữ liệu mẫu, rồi quy đổi theo số dòng dự kiến. Index cũng được tính.
- **Tệp:** repo chỉ lưu URL ảnh, không lưu file nhị phân. Tính năng nào lưu tệp (ảnh, PDF, bản quét) phải nêu rõ tệp được lưu ở đâu và tổng dung lượng chiếm dụng.

## Đã có trong code, hãy giữ nguyên như vậy

- Các thao tác đọc công khai dùng publishable key. RLS chỉ cho phép `SELECT`, và chỉ với hiện vật có `status = 'ACTIVE'`. Secret key (`SUPABASE_SECRET_KEY`) chỉ được dùng trong `app/api/admin/*` và `app/api/contribute`.
- Biến môi trường chứa khóa không có tiền tố `NEXT_PUBLIC_`. Không bao giờ commit file `.env`.
- Các lần lưu trong `/admin` không revalidate từng cái một; nút Publish revalidate một lần cho cả đợt. Liên kết thẻ dùng `prefetch={false}`. Cả hai cách này giữ số lần ghi ISR ở mức thấp.
- Máy chủ MCP chỉ đọc và bị giới hạn tốc độ theo IP mỗi phút, theo IP mỗi ngày và theo instance (`MCP_IP_PER_MINUTE`, `MCP_IP_PER_DAY`, `MCP_INSTANCE_PER_MINUTE`). Mỗi kết quả đều có `url` để trích dẫn.
- Thay đổi schema đặt trong một file dưới `supabase/migrations/`.

## Skills

`.claude/skills/` chứa ba skill:

- `supabase` và `supabase-postgres-best-practices`: dùng cho migration, RLS và index.
- `hac-mcp`: quy tắc riêng cho máy chủ MCP (chỉ đọc, không gọi mô hình, các giới hạn tốc độ, những chỗ phải cập nhật khi thêm tool). Đọc trước khi sửa `lib/mcp/`.
