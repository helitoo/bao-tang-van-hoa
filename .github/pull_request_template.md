## Mô tả

<!-- Đã thay đổi gì và vì sao, 2 đến 5 câu. -->

## Sơ đồ ca sử dụng

```mermaid
flowchart LR
  actor1["Tác nhân"]
  subgraph HAC["Hàm Anh Các"]
    uc1(["Ca sử dụng"])
  end
  actor1 --> uc1
```

## Sơ đồ tuần tự (từ đầu đến cuối)

```mermaid
sequenceDiagram
  actor U as Người dùng
  participant B as Trình duyệt
  participant N as Next.js (Vercel) hoặc site tĩnh (Cloudflare Pages)
  participant S as Supabase
  U->>B: ...
  B->>N: ...
  N->>S: ...
  S-->>N: ...
  N-->>B: ...
```

## Bốn giới hạn (dưới một nửa hạn mức miễn phí)

| Chỉ số | Ước tính | Cách tính | Đạt |
| --- | --- | --- | --- |
| Fluid Active CPU (< 2 giờ/tháng) | | | |
| Ghi ISR (< 100K/tháng) | | | |
| Dung lượng cơ sở dữ liệu (< 250 MB) | | | |
| Dung lượng tệp (< 500 MB) | | | |

## Đã kiểm thử

- [ ] `npm run build` chạy thành công
- [ ] `npm run site:build` chạy thành công (nếu đổi `site/`, `components/` hoặc dữ liệu mà site dùng)
- [ ] Đã cập nhật tài liệu liên quan (README, `docs/van-hanh.md`, `site/README.md`, CLAUDE.md), hoặc ghi rõ vì sao không cần
- [ ] Đã thử chạy cục bộ với dữ liệu thật, hoặc ghi rõ là chưa thử
