/** Guards against a cross-site post; the admin cookie is sameSite=lax, this is belt. */
export function sameOrigin(req: Request) {
  const origin = req.headers.get("origin");
  if (!origin) return true;
  try {
    return new URL(origin).host === req.headers.get("host");
  } catch {
    return false;
  }
}

const WINDOW_MS = 15 * 60 * 1000;
const MAX_FAILURES = 10;
const MAX_TRACKED = 10_000;
const failures = new Map<string, { count: number; resetAt: number }>();

/**
 * Seconds until this address may try again, 0 if it may now.
 *
 * Slows down password guessing. Lives in memory, so each server instance counts on its
 * own and a cold start forgets: a speed bump, not a hard limit. A strong ADMIN_PASSWORD
 * is still what protects the panel; add a platform firewall rule for a global limit.
 */
export function loginRetryAfter(ip: string): number {
  const entry = failures.get(ip);
  if (!entry) return 0;
  if (entry.resetAt <= Date.now()) {
    failures.delete(ip);
    return 0;
  }
  if (entry.count < MAX_FAILURES) return 0;
  return Math.ceil((entry.resetAt - Date.now()) / 1000);
}

export function recordLoginFailure(ip: string) {
  const now = Date.now();
  const entry = failures.get(ip);
  if (entry && entry.resetAt > now) {
    entry.count++;
    return;
  }
  // Bounded, so rotating addresses cannot grow the map forever. Oldest goes first.
  if (failures.size >= MAX_TRACKED) failures.delete(failures.keys().next().value!);
  failures.set(ip, { count: 1, resetAt: now + WINDOW_MS });
}
