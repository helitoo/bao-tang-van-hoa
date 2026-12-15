## Mô tả ngắn

<!-- Thay đổi gì, vì sao. 2 đến 5 câu. -->

## Sơ đồ use case

```mermaid
flowchart LR
  actor1["Tác nhân"]
  subgraph HAC["Hàm Anh Các"]
    uc1(["Use case"])
  end
  actor1 --> uc1
```

## Sơ đồ sequence (end-to-end)

```mermaid
sequenceDiagram
  actor U as Người dùng
  participant B as Trình duyệt
  participant N as Next.js (Vercel)
  participant S as Supabase
  U->>B: ...
  B->>N: ...
  N->>S: ...
  S-->>N: ...
  N-->>B: ...
```

## 4 hạn mức (dưới một nửa mức miễn phí)

| Chỉ số | Ước lượng | Cách tính | Đạt |
| --- | --- | --- | --- |
| Fluid Active CPU (< 2 giờ/tháng) | | | |
| ISR Writes (< 100K/tháng) | | | |
| Database storage (< 250 MB) | | | |
| File storage (< 500 MB) | | | |

## Đã kiểm tra

- [ ] `npm run build` chạy qua
- [ ] Đã thử trên máy với dữ liệu thật hoặc ghi rõ chưa thử
