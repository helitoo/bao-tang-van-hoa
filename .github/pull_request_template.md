## Description

<!-- What changed and why, in 2 to 5 sentences. -->

## Use case diagram

```mermaid
flowchart LR
  actor1["Actor"]
  subgraph HAC["Hàm Anh Các"]
    uc1(["Use case"])
  end
  actor1 --> uc1
```

## Sequence diagram (end to end)

```mermaid
sequenceDiagram
  actor U as User
  participant B as Browser
  participant N as Next.js (Vercel)
  participant S as Supabase
  U->>B: ...
  B->>N: ...
  N->>S: ...
  S-->>N: ...
  N-->>B: ...
```

## The four limits (under half of the free quota)

| Metric | Estimate | How | Pass |
| --- | --- | --- | --- |
| Fluid Active CPU (< 2 h/month) | | | |
| ISR writes (< 100K/month) | | | |
| Database storage (< 250 MB) | | | |
| File storage (< 500 MB) | | | |

## Tested

- [ ] `npm run build` passes
- [ ] Tried locally against real data, or says plainly that it was not
