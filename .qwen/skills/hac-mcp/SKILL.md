---
name: hac-mcp
description: Quy tắc khi sửa máy chủ MCP công khai của Hàm Anh Các (/api/mcp, lib/mcp/, lib/references.ts, scripts/mcp/, các bảng sách). Đọc trước khi thêm hoặc sửa một tool, prompt, resource, giới hạn tốc độ hay danh sách tài liệu tham khảo, và trước khi mở PR chạm vào các phần đó.
---

# Sửa máy chủ MCP của Hàm Anh Các

Máy chủ MCP cho agent AI của khách truy cập đọc kho lưu trữ. Mỗi lần gọi đều tính vào gói Vercel Hobby và Supabase Free của trang, và ai trên internet cũng gọi được. Đọc hết file này trước khi sửa bất cứ thứ gì trong `lib/mcp/`. File này bổ sung cho `CLAUDE.md` ở gốc repo, không thay thế nó.

## Những điều phải giữ nguyên

1. **Chỉ đọc.** Không tool nào ghi vào Supabase, hệ thống tệp, cache của Next.js hay bất cứ đâu. Mọi tool đều có `readOnlyHint: true` và `destructiveHint: false`.
2. **Không gọi mô hình.** Trang web không chạy LLM và không gọi API AI nào. Tool chỉ chọn, lọc và trích; agent của khách tự viết phần còn lại.
3. **Trích dẫn giữ nguyên văn.** `facts` của `build_concept_brief` được chép nguyên văn từ một hiện vật và kèm liên kết của hiện vật đó. Máy chủ không diễn đạt lại, không dịch và không gộp chúng. Một trang sách chỉ được trích khi trạng thái của nó là `ok`.
4. **Không thêm thư viện, không dùng secret.** Dùng publishable key qua `getSupabase()`. Code MCP không bao giờ đọc `SUPABASE_SECRET_KEY` hay `REVALIDATE_SECRET`.
5. **Không đổi schema khi chưa hỏi helitoo.** Bảng, cột, index hay hàm SQL mới nằm trong một migration riêng ở `supabase/migrations/` và được nêu tên trong PR. Workflow deploy không chạy migration; helitoo tự chạy.
6. **Id tài liệu tham khảo không đổi.** Id trong `lib/references.ts` xuất hiện trong lời gọi của agent và trong `hac://reference/{id}`. Chỉ thêm id mới, không đổi tên id cũ. Trang `/references` đọc cùng danh sách này, nên chữ trên trang không được thay đổi ngoài ý muốn.
7. **Tiếng Pháp và tiếng Việt không dấu.** Tìm kiếm phải ra kết quả với tiếng Pháp và với tiếng Việt gõ có dấu hoặc không dấu, như `CLAUDE.md` yêu cầu.

## Bốn giới hạn

Mỗi tính năng phải dưới một nửa mỗi hạn mức miễn phí. Nếu một thay đổi không đạt, dừng lại và báo helitoo trong PR.

| Chỉ số (mỗi tháng) | Miễn phí | Một nửa | Cách máy chủ MCP giữ dưới mức |
| --- | ---: | ---: | --- |
| Fluid Active CPU | 4 giờ | 2 giờ (7.200 giây) | `npm run mcp:check` báo lỗi khi trung bình vượt 20 ms CPU cho mỗi lần gọi chưa có trong cache |
| Ghi ISR | 200.000 | 100.000 | Code MCP không bao giờ gọi `unstable_cache`, `revalidatePath` hay `revalidateTag` |
| Dung lượng cơ sở dữ liệu | 500 MB | 250 MB | Chỉ các bảng sách tăng lên; ghi ước tính trong PR khi nạp thêm trang |
| Dung lượng tệp | 1 GB | 500 MB | Máy chủ MCP không lưu tệp nào |

Các giới hạn bảo vệ hạn mức (`lib/mcp/server.ts`): 60 lần gọi mỗi IP mỗi phút, 1.500 mỗi IP mỗi ngày, 600 mỗi instance mỗi phút, 5 lần gọi mỗi batch, 64 KB mỗi yêu cầu, kết quả giữ 10 phút trong bộ nhớ. Chỉ nâng một giới hạn khi có số đo kèm theo trong PR.

## Thêm hoặc sửa một tool

Cập nhật tất cả các chỗ sau trong cùng một PR. `npm run mcp:check` báo lỗi nếu thiếu một chỗ.

- `lib/mcp/tools.ts`: hàm, mục trong `TOOLS` (input schema có `maxLength`, `maximum` và `maxItems` ở mọi trường), và `SERVER_INSTRUCTIONS` nếu agent cần biết khi nào gọi tool đó.
- `components/homepage/McpSection.tsx`: `MCP_TOOLS`.
- `lib/messages/{vi,en,fr,zh,ja,ko}.json`: `mcp_tool_<tên>`, một dòng ngắn cho mỗi ngôn ngữ.
- `app/llms.txt/route.ts` và mục MCP trong `README.md`.
- `scripts/mcp/check.mjs`: một lời gọi với tham số thường gặp, một đầu vào sai, và tool đó trong vòng đo CPU. Thêm dòng vào `scripts/mcp/fixtures.mjs` khi bài kiểm cần. Fixture là dữ liệu giả: không chép bản ghi thật vào.

Kết quả của mỗi tool:

- có `url` trang của mọi hiện vật, bộ sưu tập và tài liệu tham khảo mà nó trả về;
- dưới 100 KB (cắt văn bản dài, phân trang danh sách dài);
- trả về `ToolError` kèm gợi ý khi đầu vào sai, không bao giờ trả stack trace;
- nói rõ cái gì còn thiếu thay vì đoán (`warnings`, `available: false`).

## Kiểm tra trước khi mở PR

```bash
npx tsc --noEmit -p .
npx eslint lib/mcp lib/references.ts lib/rateLimit.ts scripts/mcp
npm run mcp:check
```

`mcp:check` build trang với Supabase giả trong `scripts/mcp/`, nên không cần `.env`. Lệnh này in thời gian CPU của từng tool và số lần gọi mỗi tháng còn nằm trong một nửa hạn mức CPU. Chép các số đó vào PR.

## PR

- Làm trên nhánh riêng, mở PR ở dạng nháp, điền mô tả theo `.github/pull_request_template.md` như `CLAUDE.md` hướng dẫn.
- Trong phần mô tả ngắn, liệt kê mọi chỗ bị kéo theo (tool, trang, chuỗi dịch, README, migration). Ghi rõ phần chưa kiểm thử, ví dụ Supabase thật.
- Không tự merge: mỗi lần push vào `main` đều deploy lên production. helitoo review bằng tay rồi mới merge.

File này có cùng nội dung ở `.claude/skills/hac-mcp/`, `.agents/skills/hac-mcp/` và `.qwen/skills/hac-mcp/`. Sửa cả ba; `mcp:check` so sánh chúng.
