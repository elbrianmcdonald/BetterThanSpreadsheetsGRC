import { PrismaAdapter } from "@auth/prisma-adapter";
import { CredentialsSignin, type DefaultSession, type NextAuthConfig } from "next-auth";
import CredentialsProvider from "next-auth/providers/credentials";
import { UserRole } from "@prisma/client";

import { db } from "@/server/db";
import { env } from "@/env";
import { type SignInErrorCode } from "@/lib/auth/sign-in-errors";
import { resolveActiveRole, resolveSessionAccess } from "@/server/services/organization/access";
import { verifyPassword } from "@/server/services/auth/passwordService";
import {
  isRateLimited,
  recordLoginAttempt,
  clearFailedAttempts,
} from "@/server/services/auth/rateLimitService";

/**
 * Module augmentation for `next-auth` types. Allows us to add custom properties to the `session`
 * object and keep type safety.
 *
 * @see https://next-auth.js.org/getting-started/typescript#module-augmentation
 */
declare module "next-auth" {
  interface Session extends DefaultSession {
    user: {
      id: string;
      role: UserRole;
      organizationId: string;
      // Story 3.7: Assigned framework codes for auditor role access control
      assignedFrameworks: string[];
      // Role Consolidation Epic 2: staff platform role (all-org authority), or null
      // for org-bound Business Users. platformRole === ADMINISTRATOR is the platform admin.
      platformRole?: UserRole | null;
    } & DefaultSession["user"];
  }

  interface User {
    role: UserRole;
    organizationId: string;
    // Story 3.7: Assigned framework codes for auditor role access control
    assignedFrameworks: string[];
    // Role Consolidation Epic 2: staff platform role
    platformRole?: UserRole | null;
    passwordChangedAt?: number | null;
  }
}

/** The only kind of error whose reason NextAuth passes on to the login page. */
class SignInFailed extends CredentialsSignin {
  constructor(public code: SignInErrorCode) {
    super(code);
  }
}

async function rejectCredentials(email: string): Promise<never> {
  await recordLoginAttempt(email, false);
  throw new SignInFailed((await isRateLimited(email)) ? "locked" : "invalid_credentials");
}

/**
 * Options for NextAuth.js used to configure adapters, providers, callbacks, etc.
 *
 * @see https://next-auth.js.org/configuration/options
 */
export const authConfig = {
  providers: [
    /**
     * Credentials Provider for Local Authentication
     *
     * Allows users to sign in with email and password.
     * Passwords are hashed with bcrypt (12 salt rounds) and stored in the database.
     */
    CredentialsProvider({
      id: 'credentials',
      name: 'Email and Password',
      credentials: {
        email: {
          label: 'Email',
          type: 'email',
          placeholder: 'user@example.com',
        },
        password: {
          label: 'Password',
          type: 'password',
        },
      },
      async authorize(credentials) {
        if (!credentials?.email || !credentials?.password) {
          throw new SignInFailed("invalid_credentials");
        }

        const email = credentials.email as string;

        // Check rate limit
        if (await isRateLimited(email)) {
          throw new SignInFailed("locked");
        }

        // Find user by email
        const user = await db.user.findUnique({
          where: { email },
          include: { Organization: true },
        });

        // No password means an SSO account
        if (!user?.hashedPassword) {
          return rejectCredentials(email);
        }

        // Verify password
        const isValidPassword = await verifyPassword(
          credentials.password as string,
          user.hashedPassword
        );

        if (!isValidPassword) {
          return rejectCredentials(email);
        }

        // Success - record successful attempt and clear failed attempts
        await recordLoginAttempt(email, true);
        await clearFailedAttempts(email);

        // Role Consolidation Epic 2: role is derived — platformRole for staff, or
        // BUSINESS_USER via org membership. No stored User.role.
        const access = await resolveSessionAccess(db, user.id, user.organizationId);
        if (!access) {
          throw new SignInFailed("no_access");
        }

        // Return user object (NextAuth will create session)
        return {
          id: user.id,
          email: user.email,
          name: user.name,
          ...access,
        };
      },
    }),
  ],
  /**
   * Session Configuration (Story 1.6)
   *
   * JWT-based session strategy for Credentials provider:
   * - Sessions stored in JWT tokens (required for Credentials provider)
   * - 24-hour expiry aligns with NFR13 compliance
   * - CSRF protection built-in via NextAuth.js
   *
   * Note: Credentials provider does not support database sessions.
   * For SSO providers in Epic 6, we can use database sessions.
   */
  session: {
    strategy: "jwt", // JWT sessions (required for Credentials provider)
    maxAge: 24 * 60 * 60, // 24 hours (86400 seconds) - NFR13: Session expires after 24 hours of inactivity
    updateAge: 60 * 60,   // 1 hour - Extend session expiry on activity every hour
  },
  callbacks: {
    /**
     * JWT Callback
     *
     * For Credentials provider, we need to add user data to the JWT token
     * since we're not using the database adapter for Credentials auth.
     */
    async jwt({ token, user, trigger, session }) {
      // On sign-in, add user data to token
      if (user) {
        token.id = user.id;
        // Role Consolidation Epic 2: role is the derived active role (platformRole
        // for staff, else BUSINESS_USER); platformRole marks all-org staff scope.
        token.platformRole = user.platformRole ?? null;
        token.role = user.role;
        token.organizationId = user.organizationId;
        // Story 3.7: Include assigned frameworks for auditor role access control
        token.assignedFrameworks = user.assignedFrameworks ?? [];
        token.passwordChangedAt = user.passwordChangedAt ?? null;
        return token;
      }

      // Tokens live for 24 hours, so never trust the access stored in them. This runs
      // on every request that reads the session; returning null signs the user out.
      const access = await resolveSessionAccess(
        db,
        token.id as string,
        token.organizationId as string,
      );
      if (!access) return null;
      // Sessions from before this was recorded have no value, like users whose
      // password has not changed since.
      if (access.passwordChangedAt !== (token.passwordChangedAt ?? null)) return null;
      Object.assign(token, access);

      // Multi-Tenancy Epic 1 (Story 1.3): the client calls `update({ organizationId })`
      // to switch companies. Re-validate access server-side here (NFR5) — a forged
      // target the user cannot access is ignored, leaving the claim unchanged.
      if (trigger === "update") {
        const requestedOrgId = (session as { organizationId?: string } | undefined)
          ?.organizationId;
        if (requestedOrgId && requestedOrgId !== token.organizationId) {
          const role = await resolveActiveRole(db, token.id as string, requestedOrgId);
          if (role) {
            token.organizationId = requestedOrgId;
            token.role = role;
          }
        }
      }

      return token;
    },
    /**
     * Session Callback
     *
     * Enriches session with user data from JWT token (for Credentials provider)
     * or from database (for future SSO providers).
     */
    async session({ session, token }) {
      if (session.user) {
        session.user.id = token.id as string;
        session.user.role = token.role as UserRole;
        session.user.organizationId = token.organizationId as string;
        // Story 3.7: Include assigned frameworks for auditor role access control
        session.user.assignedFrameworks = (token.assignedFrameworks as string[]) ?? [];
        // Role Consolidation Epic 2: staff platform role (ADMINISTRATOR = platform admin)
        session.user.platformRole = (token.platformRole as UserRole | null) ?? null;
      }
      return session;
    },
  },
  pages: {
    signIn: "/login", // Custom login page
    error: "/auth/error", // Custom error page for OAuth failures
  },
} satisfies NextAuthConfig;
