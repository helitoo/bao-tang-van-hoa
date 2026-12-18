// Every page kind, loaded on demand by the browser entry (one JS chunk each)
export const views = {
  home: () => import("./home"),
  artifact: () => import("./artifact"),
  collections: () => import("./collections"),
  collection: () => import("./collection"),
  map: () => import("./map"),
  search: () => import("./search"),
  saved: () => import("./saved"),
  timeline: () => import("./timeline"),
  badge: () => import("./badge"),
  download: () => import("./download"),
  references: () => import("./references"),
  supporting: () => import("./supporting"),
  notFound: () => import("./notFound"),
};
export type ViewName = keyof typeof views;
