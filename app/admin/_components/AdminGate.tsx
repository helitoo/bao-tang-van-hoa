"use client";

import { createContext, useCallback, useContext, useEffect, useMemo, useState } from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { ToastContainer } from "react-toastify";

import LoadingOverlay from "@/components/LoadingOverlay";

/**
 * Login wall for every /admin page. The token lives in sessionStorage, so the
 * session ends when the tab is closed.
 */
const TOKEN_KEY = "admin-token";
const PUBLISH_WORKFLOW_URL =
  "https://github.com/helitoo/bao-tang-van-hoa/actions/workflows/publish.yml";

type FetchJson = <T>(url: string, init?: RequestInit) => Promise<T>;

/** Error thrown by fetchJson, with the HTTP status. */
export class ApiError extends Error {
  constructor(
    message: string,
    public status: number,
  ) {
    super(message);
  }
}

/** 409: the row changed since this admin loaded it (optimistic locking). */
export const isConflict = (err: unknown) => err instanceof ApiError && err.status === 409;

/** Asks whether to overwrite someone else's changes. */
export function confirmOverwrite(what: string) {
  return window.confirm(
    `${what} was changed by someone else after you opened it.\n\n` +
      `OK: overwrite their changes with your version.\n` +
      `Cancel: keep your edits open (nothing saved). Close and reopen the item to see the latest version.`,
  );
}
const AdminContext = createContext<{ fetchJson: FetchJson; quietFetchJson: FetchJson } | null>(null);

/**
 * fetch() for /api/admin/*: adds the token, throws the API error message.
 * Dims the page with the site's loading overlay until the answer arrives;
 * `quiet` skips it (batch runs, which show their own progress and Stop button).
 */
export function useAdminFetch(quiet = false): FetchJson {
  const ctx = useContext(AdminContext);
  if (!ctx) throw new Error("useAdminFetch must be used inside <AdminGate>");
  return quiet ? ctx.quietFetchJson : ctx.fetchJson;
}

function readToken() {
  try {
    return sessionStorage.getItem(TOKEN_KEY);
  } catch {
    return null;
  }
}

export default function AdminGate({ children }: { children: React.ReactNode }) {
  const [state, setState] = useState<"checking" | "anon" | "authed">("checking");
  const [token, setToken] = useState<string | null>(null);
  const pathname = usePathname();

  const logout = useCallback(() => {
    try {
      sessionStorage.removeItem(TOKEN_KEY);
    } catch {}
    setToken(null);
    setState("anon");
  }, []);

  // Validate a token left by an earlier page load in this tab
  useEffect(() => {
    const saved = readToken();
    (saved
      ? fetch("/api/admin/me", { headers: { Authorization: `Bearer ${saved}` } })
      : Promise.resolve(null)
    )
      .then((res) => {
        if (saved && res?.ok) {
          setToken(saved);
          setState("authed");
        } else logout();
      })
      .catch(logout);
  }, [logout]);

  const quietFetchJson = useCallback<FetchJson>(
    async (url, init) => {
      const res = await fetch(url, {
        ...init,
        headers: {
          "Content-Type": "application/json",
          ...init?.headers,
          Authorization: `Bearer ${token}`,
        },
      });
      const body = await res.json().catch(() => ({}));
      if (res.status === 401) logout();
      if (!res.ok) throw new ApiError(body.error || `Request failed (${res.status})`, res.status);
      return body;
    },
    [token, logout],
  );

  // Requests in flight that show the overlay
  const [inFlight, setInFlight] = useState(0);
  const fetchJson = useCallback<FetchJson>(
    <T,>(url: string, init?: RequestInit) => {
      setInFlight((n) => n + 1);
      return quietFetchJson<T>(url, init).finally(() => setInFlight((n) => n - 1));
    },
    [quietFetchJson],
  );
  const fetchers = useMemo(() => ({ fetchJson, quietFetchJson }), [fetchJson, quietFetchJson]);

  if (state === "checking") {
    return <div className="p-8 text-slate-500">Loading…</div>;
  }

  if (state === "anon") {
    return (
      <LoginForm
        onLogin={(t) => {
          try {
            sessionStorage.setItem(TOKEN_KEY, t);
          } catch {}
          setToken(t);
          setState("authed");
        }}
      />
    );
  }

  const tabs = [
    { href: "/admin/artifacts", label: "Artifacts" },
    { href: "/admin/collections", label: "Collections" },
  ];

  return (
    <AdminContext.Provider value={fetchers}>
      <header className="sticky top-0 z-30 flex items-center gap-1 border-b border-slate-200 bg-white px-3 py-1.5">
        <span className="mr-3 font-semibold">Admin</span>
        {tabs.map((t) => (
          <Link
            key={t.href}
            href={t.href}
            className={`rounded px-2.5 py-1 ${
              pathname.startsWith(t.href)
                ? "bg-slate-800 text-white"
                : "text-slate-600 hover:bg-slate-100"
            }`}
          >
            {t.label}
          </Link>
        ))}
        {/* A page puts its own header buttons here (createPortal), e.g. the artifacts stall */}
        <div id="admin-nav-slot" className="ml-2 flex items-center gap-1" />
        {/* Saves reach the public site and the MCP/API cache only with this workflow */}
        <a
          href={PUBLISH_WORKFLOW_URL}
          target="_blank"
          rel="noopener noreferrer"
          title='GitHub Actions: "Publish site (Cloudflare Pages)" → Run workflow'
          className="ml-auto rounded px-2.5 py-1 text-slate-600 hover:bg-slate-100"
        >
          Publish site ↗
        </a>
        <button
          onClick={logout}
          className="rounded px-2.5 py-1 text-slate-600 hover:bg-slate-100"
        >
          Log out
        </button>
      </header>
      <main className="p-3">{children}</main>
      {inFlight > 0 && <LoadingOverlay label="Loading…" />}
      <ToastContainer position="bottom-right" autoClose={2500} hideProgressBar />
    </AdminContext.Provider>
  );
}

function LoginForm({ onLogin }: { onLogin: (token: string) => void }) {
  const [username, setUsername] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);

  async function submit(e: React.FormEvent) {
    e.preventDefault();
    setBusy(true);
    setError("");
    try {
      const res = await fetch("/api/admin/login", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ username, password }),
      });
      const body = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(body.error || "Login failed");
      onLogin(body.token);
    } catch (err) {
      setError((err as Error).message);
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="flex min-h-screen items-center justify-center p-4">
      <form
        onSubmit={submit}
        className="w-full max-w-xs space-y-3 rounded-lg border border-slate-200 bg-white p-5"
      >
        <h1 className="text-base font-semibold">Admin sign in</h1>
        <input
          className="w-full rounded border border-slate-300 px-2.5 py-1.5 outline-none focus:border-slate-500"
          placeholder="Username"
          autoComplete="username"
          value={username}
          onChange={(e) => setUsername(e.target.value)}
          autoFocus
        />
        <input
          className="w-full rounded border border-slate-300 px-2.5 py-1.5 outline-none focus:border-slate-500"
          placeholder="Password"
          type="password"
          autoComplete="current-password"
          value={password}
          onChange={(e) => setPassword(e.target.value)}
        />
        {error && <p className="text-xs text-red-600">{error}</p>}
        <button
          disabled={busy || !username || !password}
          className="w-full rounded bg-slate-800 py-1.5 font-medium text-white disabled:opacity-50"
        >
          {busy ? "Signing in…" : "Sign in"}
        </button>
      </form>
    </div>
  );
}
