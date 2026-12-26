-- AlterEnum
ALTER TYPE "AuditAction" ADD VALUE 'DISABLE_USER';
ALTER TYPE "AuditAction" ADD VALUE 'ENABLE_USER';

-- AlterTable
ALTER TABLE "User" ADD COLUMN     "disabledAt" TIMESTAMP(3);
