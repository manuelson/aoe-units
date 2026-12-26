import { createHash, createHmac, timingSafeEqual } from "node:crypto";
import { cookies } from "next/headers";

export const ADMIN_COOKIE = "aoe_admin";

export const SESSION_SECONDS = 60 * 60 * 12;

/**
 * ponytail: one shared password in an env var, no user table. The cookie holds an expiry
 * signed with the password rather than the password itself, so reading it does not reveal
 * the secret, a stolen cookie dies with the session, and changing the password revokes
 * every session. Move to Supabase Auth if there is ever more than one moderator.
 */
function sign(expiresAt: string): string {
  const pw = process.env.ADMIN_PASSWORD;
  if (!pw) throw new Error("ADMIN_PASSWORD is not set");
  return createHmac("sha256", pw).update(`admin-session-v2:${expiresAt}`).digest("hex");
}

function safeEqual(a: string, b: string): boolean {
  // Hashed first so both sides have the same length, which timingSafeEqual requires.
  const digest = (v: string) => createHash("sha256").update(v).digest();
  return timingSafeEqual(digest(a), digest(b));
}

export function checkPassword(candidate: string): boolean {
  const pw = process.env.ADMIN_PASSWORD;
  if (!pw) return false;
  return safeEqual(candidate, pw);
}

export function sessionToken(): string {
  const expiresAt = String(Date.now() + SESSION_SECONDS * 1000);
  return `${expiresAt}.${sign(expiresAt)}`;
}

export function isValidToken(value: string): boolean {
  const [expiresAt, signature, ...rest] = value.split(".");
  if (!signature || rest.length > 0 || !/^\d+$/.test(expiresAt)) return false;
  try {
    return safeEqual(signature, sign(expiresAt)) && Number(expiresAt) > Date.now();
  } catch {
    return false;
  }
}

export async function isAuthed(): Promise<boolean> {
  const value = (await cookies()).get(ADMIN_COOKIE)?.value;
  return value ? isValidToken(value) : false;
}
