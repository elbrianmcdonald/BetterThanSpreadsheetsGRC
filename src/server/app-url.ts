import { env } from "@/env";

/** Public base URL for links in emails. docker-compose.yml sets the older NEXTAUTH_URL name. */
export const getAppUrl = () => env.AUTH_URL ?? (process.env.NEXTAUTH_URL || "http://localhost:3000");
