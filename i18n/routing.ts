import { defineRouting } from "next-intl/routing";

export const routing = defineRouting({
  // A list of all locales that are supported
  locales: ["es", "en"],

  // Used when no locale matches
  defaultLocale: "es",

  // Not httpOnly: next-intl also writes this cookie from the browser on a language switch.
  localeCookie: { secure: process.env.NODE_ENV === "production" },
});
