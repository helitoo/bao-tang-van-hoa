import { useEffect, useState, type ComponentType, type ReactNode } from "react";

type Options = { ssr?: boolean; loading?: (p: { isLoading: boolean }) => ReactNode };

/** next/dynamic with ssr: false: the loading state in the HTML, the component after mount. */
export default function dynamic<P extends object>(
  load: () => Promise<{ default: ComponentType<P> } | ComponentType<P>>,
  options: Options = {},
) {
  return function Dynamic(props: P) {
    const [Comp, setComp] = useState<ComponentType<P> | null>(null);
    useEffect(() => {
      let alive = true;
      load().then((m) => {
        if (alive) setComp(() => ("default" in m ? m.default : m));
      });
      return () => {
        alive = false;
      };
    }, []);
    if (Comp) return <Comp {...props} />;
    return <>{options.loading?.({ isLoading: true }) ?? null}</>;
  };
}
