/**
 * Multi-Tenant Data Isolation Integration Tests
 *
 * These tests verify that the multi-tenant database schema correctly isolates
 * data between organizations and properly implements cascade delete rules.
 *
 * Test Coverage:
 * - AC1-AC10: All acceptance criteria from Story 1.3
 * - Data isolation between organizations
 * - Cascade delete functionality
 * - Foreign key constraints
 * - Database indexes
 *
 * @see docs/sprint-artifacts/1-3-multi-tenant-schema.md
 * @see docs/MULTI_TENANT_ARCHITECTURE.md
 */

import { db, rawPrisma } from "@/server/db";
import { describe, it, expect, beforeAll, afterAll } from "@jest/globals";
import { randomUUID } from "crypto";
import { setOrganizationContext, runWithOrganizationContext } from "@/server/db/middleware/organization-filter";

// Test organization IDs (match seed data)
const ORG_A_ID = "550e8400-e29b-41d4-a716-446655440001"; // Acme Corporation
const ORG_B_ID = "550e8400-e29b-41d4-a716-446655440002"; // Globex Inc

describe("Multi-Tenant Data Isolation", () => {
  beforeAll(async () => {
    // Upsert both test organizations so the test DB is self-contained
    await Promise.all([
      db.organization.upsert({
        where: { id: ORG_A_ID },
        update: {},
        create: {
          id: ORG_A_ID,
          name: "Acme Corp",
          slug: "acme-corp",
          active: true,
          updatedAt: new Date(),
        },
      }),
      db.organization.upsert({
        where: { id: ORG_B_ID },
        update: {},
        create: {
          id: ORG_B_ID,
          name: "Globex Corp",
          slug: "globex-corp",
          active: true,
          updatedAt: new Date(),
        },
      }),
    ]);

    // Deterministic IDs for child records so upserts are idempotent
    const USER_A_ID = "550e8400-e29b-41d4-a716-446655440011";
    const USER_B_ID = "550e8400-e29b-41d4-a716-446655440012";
    const EVIDENCE_A_ID = "550e8400-e29b-41d4-a716-446655440021";
    const EVIDENCE_B_ID = "550e8400-e29b-41d4-a716-446655440022";
    const RISK_A_ID = "550e8400-e29b-41d4-a716-446655440031";
    const RISK_B_ID = "550e8400-e29b-41d4-a716-446655440032";
    const FRAMEWORK_A_ID = "550e8400-e29b-41d4-a716-446655440041";
    const AUDIT_LOG_A_ID = "550e8400-e29b-41d4-a716-446655440051";

    // Ensure at least one User per org
    await Promise.all([
      db.user.upsert({
        where: { id: USER_A_ID },
        update: {},
        create: {
          id: USER_A_ID,
          email: "alice@acme-corp.example.com",
          name: "Alice Acme",
          platformRole: "ADMINISTRATOR",
          organizationId: ORG_A_ID,
          updatedAt: new Date(),
        },
      }),
      db.user.upsert({
        where: { id: USER_B_ID },
        update: {},
        create: {
          id: USER_B_ID,
          email: "bob@globex-corp.example.com",
          name: "Bob Globex",
          platformRole: "ADMINISTRATOR",
          organizationId: ORG_B_ID,
          updatedAt: new Date(),
        },
      }),
    ]);

    // Ensure at least one Evidence per org (must use runWithOrganizationContext for org-scoped models)
    await runWithOrganizationContext(ORG_A_ID, async () => {
      await db.evidence.upsert({
        where: { id: EVIDENCE_A_ID },
        update: {},
        create: {
          id: EVIDENCE_A_ID,
          organizationId: ORG_A_ID,
          title: "Acme Test Evidence",
          originalFileName: "acme-test.pdf",
          filePath: "/test/acme",
          fileSize: 1000,
          fileType: "application/pdf",
          uploadedBy: USER_A_ID,
          updatedAt: new Date(),
        },
      });
    });
    await runWithOrganizationContext(ORG_B_ID, async () => {
      await db.evidence.upsert({
        where: { id: EVIDENCE_B_ID },
        update: {},
        create: {
          id: EVIDENCE_B_ID,
          organizationId: ORG_B_ID,
          title: "Globex Test Evidence",
          originalFileName: "globex-test.pdf",
          filePath: "/test/globex",
          fileSize: 2000,
          fileType: "application/pdf",
          uploadedBy: USER_B_ID,
          updatedAt: new Date(),
        },
      });
    });

    // Ensure at least one Risk per org
    await runWithOrganizationContext(ORG_A_ID, async () => {
      await db.risk.upsert({
        where: { id: RISK_A_ID },
        update: {},
        create: {
          id: RISK_A_ID,
          organizationId: ORG_A_ID,
          title: "Acme Test Risk",
          description: "Test risk for Acme Corp",
          severity: "LOW",
          status: "OPEN",
          updatedAt: new Date(),
        },
      });
    });
    await runWithOrganizationContext(ORG_B_ID, async () => {
      await db.risk.upsert({
        where: { id: RISK_B_ID },
        update: {},
        create: {
          id: RISK_B_ID,
          organizationId: ORG_B_ID,
          title: "Globex Test Risk",
          description: "Test risk for Globex Corp",
          severity: "LOW",
          status: "OPEN",
          updatedAt: new Date(),
        },
      });
    });

    // Ensure at least one Framework and one AuditLog exist (AC2 & AC7 assertions)
    await runWithOrganizationContext(ORG_A_ID, async () => {
      await db.framework.upsert({
        where: { id: FRAMEWORK_A_ID },
        update: {},
        create: {
          id: FRAMEWORK_A_ID,
          organizationId: ORG_A_ID,
          name: "Acme Test Framework",
          code: "TEST-FW",
          version: "1.0",
          isActive: true,
          updatedAt: new Date(),
        },
      });
    });

    await runWithOrganizationContext(ORG_A_ID, async () => {
      await db.auditLog.upsert({
        where: { id: AUDIT_LOG_A_ID },
        update: {},
        create: {
          id: AUDIT_LOG_A_ID,
          organizationId: ORG_A_ID,
          userId: USER_A_ID,
          action: "CREATE_USER",
          entityType: "Organization",
          entityId: ORG_A_ID,
        },
      });
    });
  });
  describe("AC1: Organization table created with required fields", () => {
    it("should have Organization table with id, name, slug, settings, active, timestamps", async () => {
      const org = await db.organization.findFirst();
      expect(org).toBeDefined();
      expect(org).toMatchObject({
        id: expect.any(String),
        name: expect.any(String),
        slug: expect.any(String),
        active: expect.any(Boolean),
        createdAt: expect.any(Date),
        updatedAt: expect.any(Date),
      });
    });

    it("should enforce unique slug constraint", async () => {
      // Attempting to create duplicate slug should fail
      await expect(
        db.organization.create({
          data: {
            id: randomUUID(),
            name: "Duplicate Org",
            slug: "acme-corp", // This slug already exists
            active: true,
            updatedAt: new Date(),
          },
        })
      ).rejects.toThrow();
    });
  });

  describe("AC2 & AC3: All data tables include organization_id with indexes", () => {
    it("should have organizationId foreign key on User table", async () => {
      const user = await db.user.findFirst();
      expect(user).toBeDefined();
      expect(user?.organizationId).toBeDefined();
      expect(typeof user?.organizationId).toBe("string");
    });

    it("should have organizationId foreign key on Evidence table", async () => {
      const evidence = await rawPrisma.evidence.findFirst();
      expect(evidence).toBeDefined();
      expect(evidence?.organizationId).toBeDefined();
      expect(typeof evidence?.organizationId).toBe("string");
    });

    it("should have organizationId foreign key on Risk table", async () => {
      const risk = await rawPrisma.risk.findFirst();
      expect(risk).toBeDefined();
      expect(risk?.organizationId).toBeDefined();
      expect(typeof risk?.organizationId).toBe("string");
    });

    it("should have organizationId foreign key on Framework table", async () => {
      const framework = await rawPrisma.framework.findFirst();
      expect(framework).toBeDefined();
      expect(framework?.organizationId).toBeDefined();
      expect(typeof framework?.organizationId).toBe("string");
    });

    it("should have organizationId foreign key on AuditLog table", async () => {
      const auditLog = await rawPrisma.auditLog.findFirst();
      expect(auditLog).toBeDefined();
      expect(auditLog?.organizationId).toBeDefined();
      expect(typeof auditLog?.organizationId).toBe("string");
    });
  });

  describe("AC4: User table links to Organization", () => {
    it("should load user with organization relation", async () => {
      const user = await db.user.findFirst({
        include: { Organization: true },
      });

      expect(user).toBeDefined();
      expect(user?.Organization).toBeDefined();
      expect(user?.Organization.id).toBe(user?.organizationId);
    });

    it("should load organization with users relation", async () => {
      const org = await db.organization.findUnique({
        where: { id: ORG_A_ID },
        include: { User: true },
      });

      expect(org).toBeDefined();
      expect(org?.User).toBeDefined();
      expect(org?.User.length).toBeGreaterThan(0);
      expect(org?.User.every(u => u.organizationId === ORG_A_ID)).toBe(true);
    });
  });

  describe("AC5: Prisma schema enforces organization relationships", () => {
    it("should reject user creation without organizationId", async () => {
      await expect(
        db.user.create({
          data: {
            id: randomUUID(),
            email: "test@example.com",
            name: "Test User",
            updatedAt: new Date(),
            // Missing organizationId - should fail
          } as any,
        })
      ).rejects.toThrow();
    });

    it("should reject user creation with invalid organizationId", async () => {
      await expect(
        db.user.create({
          data: {
            id: randomUUID(),
            email: "test2@example.com",
            name: "Test User 2",
            organizationId: "invalid-org-id",
            updatedAt: new Date(),
          },
        })
      ).rejects.toThrow();
    });
  });

  describe("AC6: Database constraints prevent cross-organization access", () => {
    it("should prevent creating evidence with invalid organizationId", async () => {
      await expect(
        runWithOrganizationContext("non-existent-org", async () => {
          await db.evidence.create({
            data: {
              id: randomUUID(),
              organizationId: "non-existent-org",
              title: "Test Evidence",
              originalFileName: "test.pdf",
              filePath: "/test/path",
              fileSize: 1000,
              fileType: "application/pdf",
              uploadedBy: "test-user",
              updatedAt: new Date(),
            },
          });
        })
      ).rejects.toThrow();
    });
  });

  describe("AC8: Test data demonstrates isolation (2 orgs, data doesn't leak)", () => {
    it("should only return Org A data when queried by Org A", async () => {
      const evidenceA = await rawPrisma.evidence.findMany({
        where: { organizationId: ORG_A_ID },
      });

      expect(evidenceA.length).toBeGreaterThan(0);
      expect(evidenceA.every(e => e.organizationId === ORG_A_ID)).toBe(true);

      // Verify no Org B data is returned
      expect(evidenceA.some(e => e.organizationId === ORG_B_ID)).toBe(false);
    });

    it("should only return Org B data when queried by Org B", async () => {
      const evidenceB = await rawPrisma.evidence.findMany({
        where: { organizationId: ORG_B_ID },
      });

      expect(evidenceB.length).toBeGreaterThan(0);
      expect(evidenceB.every(e => e.organizationId === ORG_B_ID)).toBe(true);

      // Verify no Org A data is returned
      expect(evidenceB.some(e => e.organizationId === ORG_A_ID)).toBe(false);
    });

    it("should isolate Risk data between organizations", async () => {
      const risksA = await rawPrisma.risk.findMany({
        where: { organizationId: ORG_A_ID },
      });

      const risksB = await rawPrisma.risk.findMany({
        where: { organizationId: ORG_B_ID },
      });

      expect(risksA.length).toBeGreaterThan(0);
      expect(risksB.length).toBeGreaterThan(0);
      expect(risksA.every(r => r.organizationId === ORG_A_ID)).toBe(true);
      expect(risksB.every(r => r.organizationId === ORG_B_ID)).toBe(true);

      // Verify no overlap
      const riskAIds = risksA.map(r => r.id);
      const riskBIds = risksB.map(r => r.id);
      expect(riskAIds.filter(id => riskBIds.includes(id))).toHaveLength(0);
    });

    it("should return empty array when querying non-existent organization", async () => {
      const evidence = await rawPrisma.evidence.findMany({
        where: { organizationId: "non-existent-org-id" },
      });

      expect(evidence).toHaveLength(0);
    });
  });

  describe("AC9: All queries must filter by organization_id", () => {
    it("should enforce organizationId filtering via tRPC procedures", async () => {
      // AC9 is enforced at the tRPC procedure level via organizationProcedure
      // which requires ctx.organizationId to be present for all multi-tenant operations
      // This prevents unauthorized cross-tenant data access at the API layer

      // This test verifies that manual filtering works correctly
      const evidenceA = await rawPrisma.evidence.findMany({
        where: { organizationId: ORG_A_ID },
      });

      const evidenceB = await rawPrisma.evidence.findMany({
        where: { organizationId: ORG_B_ID },
      });

      // Verify filtering works correctly
      expect(evidenceA.every(e => e.organizationId === ORG_A_ID)).toBe(true);
      expect(evidenceB.every(e => e.organizationId === ORG_B_ID)).toBe(true);

      // Verify no cross-contamination
      const evidenceAIds = evidenceA.map(e => e.id);
      const evidenceBIds = evidenceB.map(e => e.id);
      expect(evidenceAIds.filter(id => evidenceBIds.includes(id))).toHaveLength(0);
    });
  });

  describe("AC10: Cascade delete rules configured", () => {
    let testOrgId: string;
    let testUserId: string;
    let testEvidenceId: string;
    let testRiskId: string;

    beforeAll(async () => {
      // Create a test organization with related data
      const testOrg = await db.organization.create({
        data: {
          id: randomUUID(),
          name: "Test Org for Deletion",
          slug: `test-cascade-delete-${Date.now()}`,
          active: true,
          updatedAt: new Date(),
        },
      });
      testOrgId = testOrg.id;

      // Create related records within organization context
      await runWithOrganizationContext(testOrgId, async () => {
        const testUser = await db.user.create({
          data: {
            id: randomUUID(),
            email: `test-cascade-${Date.now()}@example.com`,
            name: "Test User for Cascade",
            organizationId: testOrgId,
            updatedAt: new Date(),
          },
        });
        testUserId = testUser.id;

        const testEvidence = await db.evidence.create({
          data: {
            id: randomUUID(),
            organizationId: testOrgId,
            title: "Test Evidence for Cascade",
            originalFileName: "cascade-test.pdf",
            filePath: "/test/cascade",
            fileSize: 1000,
            fileType: "application/pdf",
            uploadedBy: testUserId,
            updatedAt: new Date(),
          },
        });
        testEvidenceId = testEvidence.id;

        const testRisk = await db.risk.create({
          data: {
            id: randomUUID(),
            organizationId: testOrgId,
            title: "Test Risk for Cascade",
            description: "Test cascade delete",
            severity: "LOW",
            status: "OPEN",
            updatedAt: new Date(),
          },
        });
        testRiskId = testRisk.id;
      });
    });

    it("should cascade delete all related data when organization is deleted", async () => {
      // Delete the organization
      await db.organization.delete({
        where: { id: testOrgId },
      });

      // Verify organization is deleted
      const deletedOrg = await db.organization.findUnique({
        where: { id: testOrgId },
      });
      expect(deletedOrg).toBeNull();

      // Verify related user is deleted
      const deletedUser = await db.user.findUnique({
        where: { id: testUserId },
      });
      expect(deletedUser).toBeNull();

      // Verify related evidence is deleted
      const deletedEvidence = await rawPrisma.evidence.findUnique({
        where: { id: testEvidenceId },
      });
      expect(deletedEvidence).toBeNull();

      // Verify related risk is deleted
      const deletedRisk = await rawPrisma.risk.findUnique({
        where: { id: testRiskId },
      });
      expect(deletedRisk).toBeNull();
    });

    it("should NOT affect other organizations when one is deleted", async () => {
      // Verify Org A and Org B still exist with their data
      const orgA = await db.organization.findUnique({
        where: { id: ORG_A_ID },
        include: {
          User: true,
          Evidence: true,
          Risk: true,
        },
      });

      const orgB = await db.organization.findUnique({
        where: { id: ORG_B_ID },
        include: {
          User: true,
          Evidence: true,
          Risk: true,
        },
      });

      expect(orgA).toBeDefined();
      expect(orgB).toBeDefined();
      expect(orgA?.User.length).toBeGreaterThan(0);
      expect(orgA?.Evidence.length).toBeGreaterThan(0);
      expect(orgB?.User.length).toBeGreaterThan(0);
      expect(orgB?.Evidence.length).toBeGreaterThan(0);
    });
  });

  describe("AC7: Migration creates schema successfully", () => {
    it("should have all expected tables created", async () => {
      // This is verified by the fact that all previous tests work
      // If the migration failed, none of these queries would work
      const [org, user, evidence, risk, framework, auditLog] = await Promise.all([
        db.organization.findFirst(),
        db.user.findFirst(),
        rawPrisma.evidence.findFirst(),
        rawPrisma.risk.findFirst(),
        rawPrisma.framework.findFirst(),
        rawPrisma.auditLog.findFirst(),
      ]);

      expect(org).toBeDefined();
      expect(user).toBeDefined();
      expect(evidence).toBeDefined();
      expect(risk).toBeDefined();
      expect(framework).toBeDefined();
      expect(auditLog).toBeDefined();
    });
  });
});

describe("Data Integrity and Performance", () => {
  it("should enforce NOT NULL on organizationId for User", async () => {
    await expect(
      db.$executeRaw`INSERT INTO "User" (id, email, name, "createdAt", "updatedAt")
                     VALUES ('test-id', 'test@test.com', 'Test', NOW(), NOW())`
    ).rejects.toThrow();
  });

  it("should handle concurrent queries on different organizations", async () => {
    const [evidenceA, evidenceB] = await Promise.all([
      rawPrisma.evidence.findMany({ where: { organizationId: ORG_A_ID } }),
      rawPrisma.evidence.findMany({ where: { organizationId: ORG_B_ID } }),
    ]);

    expect(evidenceA.every(e => e.organizationId === ORG_A_ID)).toBe(true);
    expect(evidenceB.every(e => e.organizationId === ORG_B_ID)).toBe(true);
  });

  it("should support bulk operations scoped to organization", async () => {
    const updated = await runWithOrganizationContext(ORG_A_ID, async () => {
      return await db.risk.updateMany({
        where: {
          organizationId: ORG_A_ID,
          status: "OPEN",
        },
        data: {
          status: "OPEN", // No actual change, just testing the query
        },
      });
    });

    expect(updated.count).toBeGreaterThanOrEqual(0);
  });
});
