/**
 * Access is re-read from the database on every request: role changes, removed
 * memberships and disabled accounts apply to sessions that are already open.
 */

import { randomUUID } from "crypto";
import type { UserRole } from "@prisma/client";
import { rawPrisma, db } from "@/server/db";
import { appRouter } from "@/server/api/root";
import { authConfig } from "@/server/auth/config";
import { hashPassword } from "@/server/services/auth/passwordService";

const orgA = randomUUID();
const orgB = randomUUID();
const adminId = randomUUID();
const PASSWORD = "Correct-Horse-9";

const callJwt = (token: Record<string, unknown>) =>
  (
    authConfig.callbacks.jwt as unknown as (args: {
      token: Record<string, unknown>;
    }) => Promise<Record<string, unknown> | null>
  )({ token });

const signIn = async (email: string, password = PASSWORD) => {
  const provider = authConfig.providers[0] as unknown as {
    authorize: (credentials: object) => Promise<Record<string, unknown>>;
  };
  return provider.authorize({ email, password });
};

const admin = () =>
  appRouter.createCaller({
    db,
    session: {
      user: {
        id: adminId,
        email: "a@x.test",
        name: "Admin",
        image: null,
        role: "ADMINISTRATOR",
        platformRole: "ADMINISTRATOR",
        organizationId: orgA,
        assignedFrameworks: [],
      },
      expires: new Date(Date.now() + 86_400_000).toISOString(),
    },
    organizationId: orgA,
    headers: new Headers(),
  });

let hashedPassword: string;

async function createUser(platformRole: UserRole | null, memberOf: string[] = []) {
  const id = randomUUID();
  const email = `${id}@session-access.test`;
  await rawPrisma.user.create({
    data: {
      id,
      email,
      name: "User",
      platformRole,
      hashedPassword,
      organizationId: orgA,
      updatedAt: new Date(),
      OrganizationMembership: {
        create: memberOf.map((organizationId) => ({ id: randomUUID(), organizationId })),
      },
    },
  });
  return { id, email, token: { id, organizationId: orgA, role: platformRole ?? "BUSINESS_USER", platformRole } };
}

beforeAll(async () => {
  hashedPassword = await hashPassword(PASSWORD);
  for (const id of [orgA, orgB]) {
    await rawPrisma.organization.create({ data: { id, name: id, slug: id, updatedAt: new Date() } });
  }
  await rawPrisma.user.create({
    data: { id: adminId, email: `${adminId}@x.test`, platformRole: "ADMINISTRATOR", organizationId: orgA, updatedAt: new Date() },
  });
});

afterAll(async () => {
  await new Promise((resolve) => setTimeout(resolve, 300)); // background audit writes
  await rawPrisma.organization.deleteMany({ where: { id: { in: [orgA, orgB] } } });
});

it("applies a role change to an open session", async () => {
  const user = await createUser("ADMINISTRATOR");
  await admin().user.updateUserRole({ id: user.id, role: "BUSINESS_USER" });
  expect(await callJwt(user.token)).toMatchObject({
    role: "BUSINESS_USER",
    platformRole: null,
    organizationId: orgA,
  });
});

it("ends the session of a disabled user, blocks sign-in, and allows both again once enabled", async () => {
  const user = await createUser("ANALYST");
  expect(await signIn(user.email)).toMatchObject({ id: user.id, role: "ANALYST" });

  await admin().user.setUserDisabled({ id: user.id, disabled: true });
  expect(await callJwt(user.token)).toBeNull();
  await expect(signIn(user.email)).rejects.toMatchObject({ code: "no_access" });
  const { users } = await admin().user.listUsers({});
  expect(users.find((u) => u.id === user.id)?.disabledAt).toBeInstanceOf(Date);
  expect((await admin().user.listForAssignment({})).others.map((u) => u.id)).not.toContain(user.id);

  await admin().user.setUserDisabled({ id: user.id, disabled: false });
  expect(await callJwt(user.token)).toMatchObject({ role: "ANALYST" });
  expect(await signIn(user.email)).toMatchObject({ id: user.id });

  const actions = await rawPrisma.auditLog.findMany({
    where: { entityId: user.id },
    orderBy: { timestamp: "asc" },
    select: { action: true },
  });
  expect(actions.map((a) => a.action)).toEqual(["DISABLE_USER", "ENABLE_USER"]);
});

it("does not let administrators disable themselves, or others disable anyone", async () => {
  await expect(admin().user.setUserDisabled({ id: adminId, disabled: true })).rejects.toThrow(
    "Cannot disable your own account"
  );
  const user = await createUser("ANALYST");
  const manager = appRouter.createCaller({
    db,
    session: {
      user: { ...user, name: null, image: null, role: "MANAGER", platformRole: "MANAGER", organizationId: orgA, assignedFrameworks: [] },
      expires: new Date(Date.now() + 86_400_000).toISOString(),
    },
    organizationId: orgA,
    headers: new Headers(),
  });
  await expect(manager.user.setUserDisabled({ id: adminId, disabled: true })).rejects.toMatchObject({
    code: "FORBIDDEN",
  });
});

it("ends the session of a deleted user", async () => {
  const user = await createUser("ANALYST");
  await rawPrisma.user.delete({ where: { id: user.id } });
  expect(await callJwt(user.token)).toBeNull();
});

it("revokes access when a member is removed from a company", async () => {
  const user = await createUser(null, [orgA, orgB]);

  await admin().organization.removeMember({ userId: user.id });
  // Moved to the company they still belong to
  expect(await callJwt(user.token)).toMatchObject({ organizationId: orgB, role: "BUSINESS_USER" });

  await rawPrisma.organizationMembership.deleteMany({ where: { userId: user.id } });
  expect(await callJwt(user.token)).toBeNull();
  await expect(signIn(user.email)).rejects.toMatchObject({ code: "no_access" });
});

it("keeps read-only access for someone who is no longer a platform administrator", async () => {
  const user = await createUser("ADMINISTRATOR");
  await admin().organization.setPlatformAdmin({ email: user.email, isPlatformAdmin: false });
  expect(await callJwt(user.token)).toMatchObject({ role: "BUSINESS_USER", organizationId: orgA });
});

it("gives the same reason for a wrong password as for an unknown email, then locks both", async () => {
  const user = await createUser("ANALYST");
  const unknown = `${randomUUID()}@session-access.test`;
  for (const email of [user.email, unknown]) {
    for (let attempt = 1; attempt <= 4; attempt++) {
      await expect(signIn(email, "wrong")).rejects.toMatchObject({ code: "invalid_credentials" });
    }
    await expect(signIn(email, "wrong")).rejects.toMatchObject({ code: "locked" });
    await expect(signIn(email)).rejects.toMatchObject({ code: "locked" });
  }
});
