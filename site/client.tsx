import { hydrateRoot } from "react-dom/client";
import { Shell } from "./views/common";
import { views, type ViewName } from "./views";

// Page kind + props written by site/build.tsx; the HTML is the same tree, rendered at build time
const { view, props } = JSON.parse(document.getElementById("__page")!.textContent!) as {
  view: ViewName;
  props: Record<string, unknown>;
};

views[view]().then(({ default: View }) => {
  const Page = View as React.ComponentType<Record<string, unknown>>;
  hydrateRoot(
    document.getElementById("root")!,
    <Shell>
      <Page {...props} />
    </Shell>,
  );
});
