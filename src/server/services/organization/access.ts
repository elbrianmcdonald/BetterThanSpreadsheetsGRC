/**
 * Multi-Tenancy Epic 1 — organization access authority.
 *
 * Single source of truth for "may this user act in this organization, and as
 * what role?" Used by both the `organization.switch` tRPC mutation and the
 * NextAuth JWT `update` callback so the server-side access check can never be
 * bypassed by the client (NFR3, NFR5).
 */

import { UserRole } from "@prisma/client";
import type { PrismaClient } from "@prisma/client";

/**
 * Resolve the role a user would have in a given organization, or `null` if they
 * may not access it. (Role Consolidation Epic 2 — two axes.)
 *
 * - Staff carry `User.platformRole` (ANALYST/MANAGER/ADMINISTRATOR) which applies
 *   across EVERY existing organization. `isPlatformAdmin` is the legacy equivalent
 *   (→ ADMINISTRATOR) honored until the data migration populates platformRole.
 * - Otherwise the user is an org-bound Business User: a membership for that org
 *   grants access (its role during migration; BUSINESS_USER once the column drops).
 * - Everyone else gets `null` (no access).
 */
export async function resolveActiveRole(
  db: PrismaClient,
  userId: string,
  organizationId: string,
): Promise<UserRole | null> {
  const user = await db.user.findUnique({
    where: { id: userId },
    select: { platformRole: true, disabledAt: true },
  });

  if (!user || user.disabledAt) return null;

  // Staff (platform-scoped) authority applies to every existing organization.
  if (user.platformRole) {
    const org = await db.organization.findUnique({
      where: { id: organizationId },
      select: { id: true },
    });
    return org ? user.platformRole : null;
  }

  // Org-bound Business User: membership EXISTENCE implies the BUSINESS_USER role
  // (role is not stored on the membership — the user is a read-only org viewer).
  const membership = await db.organizationMembership.findUnique({
    where: { userId_organizationId: { userId, organizationId } },
    select: { id: true },
  });
  if (membership) return UserRole.BUSINESS_USER;

  return null;
}

/**
 * What a signed-in user may do right now, read from the database so that role
 * changes, removed memberships and disabled accounts apply to open sessions.
 *
 * Prefers `organizationId`, then the user's home organization, then any other
 * company they belong to. Returns `null` when the user has no access at all.
 */
export async function resolveSessionAccess(
  db: PrismaClient,
  userId: string,
  organizationId: string | null | undefined,
) {
  const user = await db.user.findUnique({
    where: { id: userId },
    select: {
      organizationId: true,
      platformRole: true,
      disabledAt: true,
      passwordChangedAt: true,
      assignedFrameworks: true,
      OrganizationMembership: {
        select: { organizationId: true },
        orderBy: { createdAt: "asc" },
      },
    },
  });
  if (!user || user.disabledAt) return null;

  const candidates = new Set([
    organizationId,
    user.organizationId,
    ...user.OrganizationMembership.map((m) => m.organizationId),
  ]);
  for (const candidate of candidates) {
    const role = candidate && (await resolveActiveRole(db, userId, candidate));
    if (role) {
      return {
        organizationId: candidate,
        role,
        platformRole: user.platformRole,
        assignedFrameworks: user.assignedFrameworks,
        passwordChangedAt: user.passwordChangedAt?.getTime() ?? null,
      };
    }
  }
  return null;
}

/**
 * List the organizations a user may switch into: their membership orgs, or every
 * active organization if they are a platform admin. Sorted by name.
 */
export async function listAccessibleOrganizations(
  db: PrismaClient,
  userId: string,
): Promise<Array<{ id: string; name: string }>> {
  const user = await db.user.findUnique({
    where: { id: userId },
    select: { platformRole: true },
  });

  // Staff (platformRole set) reach every active org; Business Users see only theirs.
  if (user?.platformRole) {
    return db.organization.findMany({
      where: { active: true },
      select: { id: true, name: true },
      orderBy: { name: "asc" },
    });
  }

  const memberships = await db.organizationMembership.findMany({
    where: { userId },
    select: { Organization: { select: { id: true, name: true } } },
    orderBy: { Organization: { name: "asc" } },
  });
  return memberships.map((m) => m.Organization);
}
