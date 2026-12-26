-- CreateEnum
CREATE TYPE "EnterpriseRiskScoreSource" AS ENUM ('CALCULATED', 'MANUAL');

-- CreateEnum
CREATE TYPE "RiskControlLinkType" AS ENUM ('MITIGATING', 'GAP', 'AFFECTED');

-- CreateEnum
CREATE TYPE "FindingControlLinkType" AS ENUM ('VIOLATION', 'WEAKNESS', 'OBSERVATION');

-- CreateEnum
CREATE TYPE "AuditAction" AS ENUM ('CREATE_USER', 'UPDATE_USER', 'DELETE_USER', 'UPDATE_ROLE', 'UPDATE_USER_ROLE', 'PASSWORD_RESET', 'PASSWORD_CHANGE', 'UPLOAD_EVIDENCE', 'UPDATE_EVIDENCE', 'DELETE_EVIDENCE', 'RESTORE_EVIDENCE', 'REPLACE_EVIDENCE_FILE', 'TAG_EVIDENCE', 'VIEW_EVIDENCE', 'DOWNLOAD_EVIDENCE', 'LINK_EVIDENCE_TO_RISK', 'UNLINK_EVIDENCE_FROM_RISK', 'CREATE_EVIDENCE_REQUEST', 'FULFILL_EVIDENCE_REQUEST', 'CANCEL_EVIDENCE_REQUEST', 'SEND_EVIDENCE_REQUEST_EMAIL', 'SEND_EVIDENCE_REQUEST_REMINDER', 'SEND_EMAIL', 'EMAIL_SEND_FAILED', 'CREATE_RISK', 'UPDATE_RISK', 'DELETE_RISK', 'ADD_REMEDIATION_OPTION', 'UPDATE_REMEDIATION_OPTION', 'DELETE_REMEDIATION_OPTION', 'ASSIGN_RISK', 'REASSIGN_RISK', 'CLOSE_RISK', 'REOPEN_RISK', 'ADD_RISK_COMMENT', 'UPDATE_RISK_COMMENT', 'DELETE_RISK_COMMENT', 'UPDATE_RISK_STATUS', 'ACTIVATE_FRAMEWORK', 'DEACTIVATE_FRAMEWORK', 'IMPORT_OSCAL_CATALOG', 'FRAMEWORK_IMPORT', 'UPDATE_OSCAL_CATALOG', 'CONTROL_ADDED', 'CONTROL_DEPRECATED', 'CONTROL_MODIFIED', 'ACTIVATE_DOMAIN', 'DEACTIVATE_DOMAIN', 'REORDER_DOMAINS', 'CREATE_MAPPING', 'UPDATE_MAPPING', 'DELETE_MAPPING', 'SIGN_IN', 'SIGN_OUT', 'FAILED_LOGIN', 'AUTHORIZATION_FAILED', 'BACKUP_CREATED', 'SYSTEM_CONFIGURATION_CHANGED', 'EXPORT_RISKS', 'EXPORT_FINDINGS', 'EXPORT_EVIDENCE_PACKAGE', 'EXPORT_DELIVERABLE', 'ENGAGEMENT_CREATED', 'ENGAGEMENT_UPDATED', 'ENGAGEMENT_DELIVERED', 'TOXIC_CHAIN_CREATED', 'TOXIC_CHAIN_DELETED', 'ASSIGN_FINDING', 'REASSIGN_FINDING', 'OWNER_CASCADED_FROM_ASSIGNEE', 'FINDING_CREATED', 'FINDING_TRANSITIONED', 'FINDING_ACCEPTED', 'FINDING_RESCORED', 'FINDING_RISK_LINKED', 'FINDING_RISK_UNLINKED', 'RISK_SCORE_RECALCULATED', 'ASSESSMENT_CREATED', 'ASSESSMENT_TRANSITIONED', 'ASSESSMENT_APPROVED', 'ASSESSMENT_REJECTED', 'RISK_REGISTER_ENTRY_CREATED', 'LINK_RISK_TO_CONTROL', 'UNLINK_RISK_FROM_CONTROL', 'UPDATE_RISK_CONTROL_LINK', 'LINK_FINDING_TO_CONTROL', 'UNLINK_FINDING_FROM_CONTROL', 'UPDATE_FINDING_CONTROL_LINK', 'FINDING_SLA_BREACHED', 'RISK_MITRE_UPDATED', 'RISK_TREATMENT_CREATED', 'RISK_TREATMENT_COMPLETED', 'RISK_TREATMENT_SLA_BREACHED', 'RISK_SPAWNED_FROM_FINDING', 'CREATE_CONTROL', 'UPDATE_CONTROL', 'DELETE_CONTROL', 'DEPRECATE_CONTROL', 'RESTORE_CONTROL', 'BULK_IMPORT_CONTROLS', 'BULK_DEPRECATE_CONTROLS', 'BULK_RESTORE_CONTROLS', 'BULK_DELETE_CONTROLS', 'STRATEGY_CREATED', 'STRATEGY_UPDATED', 'STRATEGY_DELETED', 'GOAL_CREATED', 'GOAL_UPDATED', 'GOAL_DELETED', 'GOAL_REORDERED', 'OBJECTIVE_CREATED', 'OBJECTIVE_UPDATED', 'OBJECTIVE_DELETED', 'OBJECTIVE_REORDERED', 'OBJECTIVE_RISK_LINKED', 'OBJECTIVE_RISK_UNLINKED', 'OBJECTIVE_CONTROL_LINKED', 'OBJECTIVE_CONTROL_UNLINKED', 'OBJECTIVE_EVIDENCE_LINKED', 'OBJECTIVE_EVIDENCE_UNLINKED', 'ASSESSMENT_PROJECT_CREATED', 'ASSESSMENT_PROJECT_UPDATED', 'ASSESSMENT_PROJECT_CLAIMED', 'ASSESSMENT_PROJECT_ASSIGNED', 'ASSESSMENT_PROJECT_SUBMITTED', 'ASSESSMENT_PROJECT_APPROVED', 'ASSESSMENT_PROJECT_REJECTED', 'ASSESSMENT_RISK_RESCINDED', 'VENDOR_CREATED', 'VENDOR_UPDATED', 'VENDOR_STATUS_CHANGED', 'VENDOR_DELETED', 'VENDOR_TIER_CHANGED', 'VENDOR_REVIEW_DATE_OVERRIDDEN', 'VENDOR_ASSESSMENT_CREATED', 'VENDOR_ASSESSMENT_UPDATED', 'VENDOR_ASSESSMENT_STATUS_CHANGED', 'VENDOR_ASSESSMENT_ASSIGNEE_CHANGED', 'VENDOR_ASSESSMENT_COMPLETED', 'VENDOR_ASSESSMENT_COMMENT_ADDED', 'QUESTIONNAIRE_TEMPLATE_CREATED', 'QUESTIONNAIRE_TEMPLATE_UPDATED', 'QUESTIONNAIRE_TEMPLATE_DELETED', 'QUESTIONNAIRE_ATTACHED', 'QUESTIONNAIRE_DETACHED', 'QUESTIONNAIRE_SENT', 'QUESTIONNAIRE_VOIDED', 'QUESTIONNAIRE_RESPONSE_SCORED', 'BIA_CONFIG_UPDATED', 'BIA_IMPACT_CATEGORY_CREATED', 'BIA_IMPACT_CATEGORY_UPDATED', 'BIA_IMPACT_CATEGORY_DELETED', 'BIA_TIER_DEFINITION_CREATED', 'BIA_TIER_DEFINITION_UPDATED', 'BIA_TIER_DEFINITION_DELETED', 'BIA_TIER_CRITERIA_UPDATED', 'BIA_TIME_PERIOD_CREATED', 'BIA_TIME_PERIOD_UPDATED', 'BIA_TIME_PERIOD_DELETED', 'BUSINESS_FUNCTION_CREATED', 'BUSINESS_FUNCTION_UPDATED', 'BUSINESS_FUNCTION_DELETED', 'BUSINESS_PROCESS_CREATED', 'BUSINESS_PROCESS_UPDATED', 'BUSINESS_PROCESS_STATUS_CHANGED', 'BUSINESS_PROCESS_OWNER_CHANGED', 'BUSINESS_PROCESS_TIER_CALCULATED', 'BUSINESS_PROCESS_TIER_OVERRIDDEN', 'BUSINESS_PROCESS_ASSESSMENT_COMPLETED', 'BUSINESS_PROCESS_DEPENDENCY_ADDED', 'BUSINESS_PROCESS_DEPENDENCY_REMOVED', 'BUSINESS_PROCESS_VENDOR_LINKED', 'BUSINESS_PROCESS_VENDOR_UNLINKED', 'BUSINESS_PROCESS_RISK_LINKED', 'BUSINESS_PROCESS_RISK_UNLINKED', 'BUSINESS_PROCESS_RESOURCE_DEPS_UPDATED', 'BUSINESS_PROCESS_PEAK_TIME_UPDATED', 'ASSET_CREATED', 'ASSET_UPDATED', 'ASSET_STATUS_CHANGED', 'ASSET_TIER_RECALCULATED', 'ASSET_PROCESS_LINKED', 'ASSET_PROCESS_UNLINKED', 'CREATE_ENTERPRISE_RISK', 'UPDATE_ENTERPRISE_RISK', 'REVIEW_ENTERPRISE_RISK', 'DELETE_ENTERPRISE_RISK', 'SWITCH_ORGANIZATION', 'CREATE_ORGANIZATION', 'DELETE_ORGANIZATION', 'MEMBERSHIP_GRANTED', 'MEMBERSHIP_ROLE_UPDATED', 'MEMBERSHIP_REVOKED', 'UPDATE_PLATFORM_ADMIN', 'CREATE_COMPLIANCE_PLAN', 'BRIDGE_COMPLIANCE_PLAN', 'UPDATE_COMPLIANCE_PLAN_ITEM');

-- CreateEnum
CREATE TYPE "RiskStatus" AS ENUM ('DRAFT', 'PENDING_REVIEW', 'OPEN', 'ASSIGNED', 'REMEDIATED', 'CLOSED');

-- CreateEnum
CREATE TYPE "StrategyStatus" AS ENUM ('DRAFT', 'ACTIVE', 'COMPLETED', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "ObjectiveStatus" AS ENUM ('NOT_STARTED', 'IN_PROGRESS', 'AT_RISK', 'COMPLETED');

-- CreateEnum
CREATE TYPE "KpiType" AS ENUM ('MANUAL_PERCENTAGE', 'MANUAL_COUNT', 'MANUAL_BOOLEAN', 'RISK_REMEDIATION_RATE', 'RISK_OPEN_COUNT', 'HIGH_SEVERITY_RISK_COUNT', 'CONTROL_IMPLEMENTATION_RATE', 'CONTROL_EFFECTIVENESS_AVG', 'EVIDENCE_FRESHNESS_RATE', 'EVIDENCE_COVERAGE');

-- CreateEnum
CREATE TYPE "ChangeType" AS ENUM ('CREATE', 'UPDATE', 'DELETE');

-- CreateEnum
CREATE TYPE "AssetCriticality" AS ENUM ('CRITICAL', 'HIGH', 'MEDIUM', 'LOW', 'NONE');

-- CreateEnum
CREATE TYPE "Severity" AS ENUM ('HIGH', 'MEDIUM', 'LOW');

-- CreateEnum
CREATE TYPE "UserRole" AS ENUM ('ADMINISTRATOR', 'MANAGER', 'ANALYST', 'BUSINESS_USER');

-- CreateEnum
CREATE TYPE "RiskEvidenceLinkType" AS ENUM ('FINDING', 'REMEDIATION');

-- CreateEnum
CREATE TYPE "RiskFindingSource" AS ENUM ('VULNERABILITY_SCAN', 'PENETRATION_TEST', 'AUDIT_FINDING', 'SECURITY_REVIEW', 'COMPLIANCE_ASSESSMENT', 'OTHER');

-- CreateEnum
CREATE TYPE "TreatmentDecision" AS ENUM ('ACCEPT', 'REMEDIATE', 'TRANSFER', 'AVOID');

-- CreateEnum
CREATE TYPE "TreatmentActionStatus" AS ENUM ('NOT_STARTED', 'IN_PROGRESS', 'COMPLETED', 'ON_HOLD', 'CANCELLED');

-- CreateEnum
CREATE TYPE "EffortLevel" AS ENUM ('LOW', 'MEDIUM', 'HIGH', 'VERY_HIGH');

-- CreateEnum
CREATE TYPE "RemediationPriority" AS ENUM ('RECOMMENDED', 'ALTERNATIVE', 'NOT_RECOMMENDED');

-- CreateEnum
CREATE TYPE "SelectionStatus" AS ENUM ('PENDING', 'ACCEPTED', 'REJECTED');

-- CreateEnum
CREATE TYPE "RiskTemplateCategory" AS ENUM ('CLOUD_INFRASTRUCTURE', 'ACCESS_CONTROL', 'DATA_SECURITY', 'NETWORK_SECURITY', 'APPLICATION_SECURITY');

-- CreateEnum
CREATE TYPE "EvidenceRequestStatus" AS ENUM ('PENDING', 'FULFILLED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "CommentType" AS ENUM ('GENERAL', 'QUESTION', 'REMEDIATION_UPDATE', 'DECISION_RATIONALE', 'VERIFICATION_NOTE');

-- CreateEnum
CREATE TYPE "EmailQueueStatus" AS ENUM ('PENDING', 'SENT', 'FAILED', 'RETRYING');

-- CreateEnum
CREATE TYPE "FindingSource" AS ENUM ('AUDIT', 'PENTEST', 'SCANNER', 'INCIDENT', 'MANUAL', 'RISK_ASSESSMENT');

-- CreateEnum
CREATE TYPE "FindingStatus" AS ENUM ('NEW', 'NEEDS_INFO', 'TRIAGED', 'CLOSED', 'DUPLICATE', 'REJECTED');

-- CreateEnum
CREATE TYPE "AssessmentStatus" AS ENUM ('DRAFT', 'APPROVED', 'REJECTED');

-- CreateEnum
CREATE TYPE "AssessmentTaskStatus" AS ENUM ('PENDING', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "UnifiedAssessmentType" AS ENUM ('RISK_DISCOVERY', 'RISK_ASSESSMENT', 'FINDING_CREATION', 'VENDOR_ASSESSMENT', 'BIA_ASSESSMENT', 'COMPLIANCE_ASSESSMENT');

-- CreateEnum
CREATE TYPE "AssessmentProjectStatus" AS ENUM ('IN_PROGRESS', 'SUBMITTED', 'APPROVED');

-- CreateEnum
CREATE TYPE "RiskDiscoveryStatus" AS ENUM ('PENDING', 'PUBLISHED');

-- CreateEnum
CREATE TYPE "TreatmentType" AS ENUM ('ACCEPT', 'MITIGATE', 'TRANSFER', 'AVOID');

-- CreateEnum
CREATE TYPE "RiskRegisterStatus" AS ENUM ('OPEN', 'IN_TREATMENT', 'ACCEPTED', 'TRANSFERRED', 'MITIGATED', 'CLOSED');

-- CreateEnum
CREATE TYPE "EmailType" AS ENUM ('RISK_ASSIGNED', 'STATUS_CHANGED', 'DECISION_REQUIRED', 'EVIDENCE_REQUESTED', 'RISK_CLOSED', 'COMMENT_ADDED', 'SLA_AT_RISK', 'SLA_BREACHED', 'QUESTIONNAIRE_ASSIGNED', 'ASSESSMENT_STATUS_CHANGED', 'VENDOR_OWNER_ASSIGNED', 'QUESTIONNAIRE_RESPONSE', 'REVIEW_DUE_REMINDER', 'REVIEW_OVERDUE');

-- CreateEnum
CREATE TYPE "MitreSyncStatus" AS ENUM ('SUCCESS', 'FAILED', 'IN_PROGRESS');

-- CreateEnum
CREATE TYPE "ControlType" AS ENUM ('PREVENTIVE', 'DETECTIVE', 'CORRECTIVE', 'COMPENSATING');

-- CreateEnum
CREATE TYPE "ControlNature" AS ENUM ('TECHNICAL', 'ADMINISTRATIVE', 'PHYSICAL');

-- CreateEnum
CREATE TYPE "AutomationLevel" AS ENUM ('MANUAL', 'SEMI_AUTOMATED', 'AUTOMATED');

-- CreateEnum
CREATE TYPE "OrgControlStatus" AS ENUM ('NOT_IMPLEMENTED', 'PLANNED', 'PARTIALLY_IMPLEMENTED', 'IMPLEMENTED', 'DEPRECATED');

-- CreateEnum
CREATE TYPE "ControlFrequency" AS ENUM ('CONTINUOUS', 'DAILY', 'WEEKLY', 'MONTHLY', 'QUARTERLY', 'ANNUALLY', 'EVENT_TRIGGERED');

-- CreateEnum
CREATE TYPE "TestResult" AS ENUM ('PASS', 'FAIL', 'PARTIAL', 'NOT_APPLICABLE');

-- CreateEnum
CREATE TYPE "DeficiencySeverity" AS ENUM ('CRITICAL', 'HIGH', 'MEDIUM', 'LOW');

-- CreateEnum
CREATE TYPE "RemediationStatus" AS ENUM ('OPEN', 'IN_PROGRESS', 'COMPLETED', 'ACCEPTED_RISK', 'DEFERRED');

-- CreateEnum
CREATE TYPE "AssignmentRole" AS ENUM ('OWNER', 'OPERATOR', 'REVIEWER');

-- CreateEnum
CREATE TYPE "EvidenceArtifactType" AS ENUM ('LOG', 'TICKET', 'SCREENSHOT', 'APPROVAL', 'POLICY_DOCUMENT', 'CONFIGURATION', 'OTHER');

-- CreateEnum
CREATE TYPE "RiskOrgControlRole" AS ENUM ('IN_PLACE', 'NEEDED');

-- CreateEnum
CREATE TYPE "MappingStatus" AS ENUM ('SUGGESTED', 'CONFIRMED', 'REJECTED');

-- CreateEnum
CREATE TYPE "StandardStatus" AS ENUM ('DRAFT', 'ACTIVE', 'DEPRECATED');

-- CreateEnum
CREATE TYPE "StandardControlCriticality" AS ENUM ('HIGH', 'MEDIUM', 'LOW');

-- CreateEnum
CREATE TYPE "StandardMappingType" AS ENUM ('EQUIVALENT', 'SUBSET_OF', 'SUPERSET_OF', 'INTERSECTS');

-- CreateEnum
CREATE TYPE "FrameworkMappingType" AS ENUM ('EQUIVALENT', 'SUBSET_OF', 'SUPERSET_OF', 'INTERSECTS');

-- CreateEnum
CREATE TYPE "BaseType" AS ENUM ('FRAMEWORK', 'STANDARD');

-- CreateEnum
CREATE TYPE "ControlExceptionStatus" AS ENUM ('PENDING', 'APPROVED', 'DENIED', 'EXPIRED');

-- CreateEnum
CREATE TYPE "MaturityFrameworkType" AS ENUM ('NIST_CSF_2', 'C2M2', 'OWASP_SAMM');

-- CreateEnum
CREATE TYPE "AssessmentDepth" AS ENUM ('FUNCTION', 'CATEGORY', 'SUBCATEGORY');

-- CreateEnum
CREATE TYPE "AssessmentMode" AS ENUM ('SELF', 'GUIDED', 'HYBRID');

-- CreateEnum
CREATE TYPE "MaturityAssessmentStatus" AS ENUM ('DRAFT', 'IN_PROGRESS', 'IN_REVIEW', 'COMPLETED', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "AssessorAssignmentStatus" AS ENUM ('PENDING', 'IN_PROGRESS', 'SUBMITTED');

-- CreateEnum
CREATE TYPE "MaturityScoringScale" AS ENUM ('NIST_TIERS', 'CMMI_MATURITY');

-- CreateEnum
CREATE TYPE "ComplianceStatus" AS ENUM ('COMPLIANT', 'NON_COMPLIANT', 'PARTIALLY_COMPLIANT', 'NOT_ASSESSED', 'NOT_APPLICABLE');

-- CreateEnum
CREATE TYPE "ComplianceAssessmentStatus" AS ENUM ('DRAFT', 'IN_PROGRESS', 'IN_REVIEW', 'COMPLETED', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "VendorStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'UNDER_REVIEW', 'OFFBOARDED');

-- CreateEnum
CREATE TYPE "VendorRiskTier" AS ENUM ('CRITICAL', 'HIGH', 'MEDIUM', 'LOW');

-- CreateEnum
CREATE TYPE "VendorAssessmentStatus" AS ENUM ('DRAFT', 'IN_PROGRESS', 'IN_REVIEW', 'COMPLETED');

-- CreateEnum
CREATE TYPE "VendorAssessmentRecommendation" AS ENUM ('APPROVE', 'CONDITIONAL_APPROVE', 'REJECT');

-- CreateEnum
CREATE TYPE "QuestionnaireUsageType" AS ENUM ('VENDOR_ASSESSMENT', 'RISK_ASSESSMENT');

-- CreateEnum
CREATE TYPE "RiskQuestionStatus" AS ENUM ('IMPLEMENTED', 'PARTIAL', 'NOT_IMPLEMENTED', 'NOT_APPLICABLE');

-- CreateEnum
CREATE TYPE "QuestionType" AS ENUM ('TEXT', 'YES_NO', 'MULTI_CHOICE', 'FILE_UPLOAD');

-- CreateEnum
CREATE TYPE "QuestionnaireStatus" AS ENUM ('DRAFT', 'SENT', 'VIEWED', 'IN_PROGRESS', 'COMPLETED', 'VOIDED');

-- CreateEnum
CREATE TYPE "ResponseScore" AS ENUM ('ACCEPTABLE', 'NEEDS_FOLLOWUP', 'UNACCEPTABLE');

-- CreateEnum
CREATE TYPE "BusinessProcessStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'UNDER_REVIEW', 'DELETED');

-- CreateEnum
CREATE TYPE "BIAAssessmentStatus" AS ENUM ('NOT_STARTED', 'DRAFT', 'COMPLETED');

-- CreateEnum
CREATE TYPE "BIAAssessmentRequestStatus" AS ENUM ('PENDING', 'COMPLETED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "AssetType" AS ENUM ('SERVER', 'DATABASE', 'APPLICATION', 'NETWORK', 'STORAGE', 'ENDPOINT');

-- CreateEnum
CREATE TYPE "AssetStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'DECOMMISSIONED', 'UNDER_MAINTENANCE');

-- CreateEnum
CREATE TYPE "HostnameMode" AS ENUM ('AUTO', 'BYOC');

-- CreateEnum
CREATE TYPE "ContingencyBIAStatus" AS ENUM ('DRAFT', 'FINAL');

-- CreateEnum
CREATE TYPE "HasBCP" AS ENUM ('YES', 'NO', 'NA');

-- CreateEnum
CREATE TYPE "ContingencyImpactLevel" AS ENUM ('SEVERE', 'MODERATE', 'MINIMAL');

-- CreateEnum
CREATE TYPE "AssessmentKind" AS ENUM ('COMPLIANCE', 'VENDOR', 'RISK', 'MATURITY', 'BIA');

-- CreateEnum
CREATE TYPE "EngagementStatus" AS ENUM ('SCOPING', 'SCHEDULED', 'FIELDWORK', 'REVIEW', 'DELIVERED');

-- CreateEnum
CREATE TYPE "EngagementPhase" AS ENUM ('setup', 'schedule', 'stakeholders', 'evidence', 'interviews', 'review');

-- CreateEnum
CREATE TYPE "RaciRole" AS ENUM ('R', 'A', 'C', 'I');

-- CreateEnum
CREATE TYPE "EngagementEvidenceStatus" AS ENUM ('REQUESTED', 'PARTIAL', 'RECEIVED');

-- CreateEnum
CREATE TYPE "CompliancePlanStatus" AS ENUM ('DRAFT', 'ACTIVE', 'COMPLETE', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "CompliancePlanControlKind" AS ENUM ('FRAMEWORK_CONTROL', 'STANDARD_CONTROL', 'ORGANIZATIONAL_CONTROL', 'MATURITY_CONTROL', 'MATURITY_DOMAIN');

-- CreateEnum
CREATE TYPE "CompliancePlanItemStatus" AS ENUM ('OPEN', 'IN_PROGRESS', 'IN_REVIEW', 'COMPLETE', 'RISK_ACCEPTED', 'DEFERRED');

-- CreateEnum
CREATE TYPE "CompliancePlanSourceKind" AS ENUM ('COMPLIANCE_ASSESSMENT', 'MATURITY_ASSESSMENT', 'STANDARD_EXCEPTION', 'ORG_DEFICIENCY');

-- CreateTable
CREATE TABLE "Account" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "provider" TEXT NOT NULL,
    "providerAccountId" TEXT NOT NULL,
    "refresh_token" TEXT,
    "access_token" TEXT,
    "expires_at" INTEGER,
    "token_type" TEXT,
    "scope" TEXT,
    "id_token" TEXT,
    "session_state" TEXT,
    "refresh_token_expires_in" INTEGER,

    CONSTRAINT "Account_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AuditLog" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "userId" TEXT,
    "action" "AuditAction" NOT NULL,
    "entityType" TEXT NOT NULL,
    "entityId" TEXT NOT NULL,
    "changes" JSONB,
    "timestamp" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ipAddress" TEXT,
    "userAgent" TEXT,
    "actorName" TEXT,
    "actorRole" TEXT,

    CONSTRAINT "AuditLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Control" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "frameworkId" TEXT NOT NULL,
    "controlId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "guidance" TEXT,
    "testInstructions" TEXT,
    "acceptanceCriteria" TEXT,
    "parentControlId" TEXT,
    "baselines" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "isOscalImported" BOOLEAN NOT NULL DEFAULT false,
    "isCustom" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Control_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ControlDomain" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "sortOrder" INTEGER NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ControlDomain_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ControlDomainMapping" (
    "id" TEXT NOT NULL,
    "controlDomainId" TEXT NOT NULL,
    "frameworkCode" TEXT NOT NULL,
    "controlId" TEXT NOT NULL,
    "confidence" INTEGER NOT NULL DEFAULT 100,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ControlDomainMapping_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Evidence" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "originalFileName" TEXT NOT NULL,
    "description" TEXT,
    "filePath" TEXT NOT NULL,
    "fileSize" INTEGER NOT NULL,
    "fileType" TEXT NOT NULL,
    "uploadedBy" TEXT NOT NULL,
    "currentVersion" INTEGER NOT NULL DEFAULT 1,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "deletedAt" TIMESTAMP(3),
    "businessUnitId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Evidence_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EvidenceVersion" (
    "id" TEXT NOT NULL,
    "evidenceId" TEXT NOT NULL,
    "versionNumber" INTEGER NOT NULL,
    "filename" TEXT NOT NULL,
    "fileSize" INTEGER NOT NULL,
    "storagePath" TEXT NOT NULL,
    "changeReason" TEXT NOT NULL,
    "uploadedById" TEXT NOT NULL,
    "uploadedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "EvidenceVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EvidenceControlDomain" (
    "id" TEXT NOT NULL,
    "evidenceId" TEXT NOT NULL,
    "controlDomainId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "EvidenceControlDomain_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ControlDomainControl" (
    "id" TEXT NOT NULL,
    "controlDomainId" TEXT NOT NULL,
    "controlId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ControlDomainControl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ControlDomainStandardControl" (
    "id" TEXT NOT NULL,
    "controlDomainId" TEXT NOT NULL,
    "standardControlId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ControlDomainStandardControl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ControlDomainMaturityDomain" (
    "id" TEXT NOT NULL,
    "controlDomainId" TEXT NOT NULL,
    "maturityDomainId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ControlDomainMaturityDomain_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Framework" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "version" TEXT NOT NULL,
    "description" TEXT,
    "publicationDate" TIMESTAMP(3),
    "sourceUrl" TEXT,
    "oscalCatalog" JSONB,
    "isActive" BOOLEAN NOT NULL DEFAULT false,
    "activatedAt" TIMESTAMP(3),
    "activatedBy" TEXT,
    "targetCompletionDate" TIMESTAMP(3),
    "deactivatedAt" TIMESTAMP(3),
    "deactivatedBy" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Framework_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LoginAttempt" (
    "id" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "ipAddress" TEXT,
    "success" BOOLEAN NOT NULL DEFAULT false,
    "timestamp" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "LoginAttempt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Organization" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "settings" JSONB,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "baseType" "BaseType",
    "baseFrameworkId" TEXT,
    "baseStandardId" TEXT,

    CONSTRAINT "Organization_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrganizationMembership" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "OrganizationMembership_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Strategy" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "fiscalYearStart" INTEGER NOT NULL,
    "fiscalYearEnd" INTEGER NOT NULL,
    "status" "StrategyStatus" NOT NULL DEFAULT 'DRAFT',
    "ownerId" TEXT,
    "createdById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Strategy_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Goal" (
    "id" TEXT NOT NULL,
    "strategyId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "targetDate" TIMESTAMP(3),
    "ownerId" TEXT,
    "createdById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Goal_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Objective" (
    "id" TEXT NOT NULL,
    "goalId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "status" "ObjectiveStatus" NOT NULL DEFAULT 'NOT_STARTED',
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "dueDate" TIMESTAMP(3),
    "kpiType" "KpiType" NOT NULL DEFAULT 'MANUAL_PERCENTAGE',
    "targetValue" DOUBLE PRECISION,
    "currentValue" DOUBLE PRECISION DEFAULT 0,
    "createdById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Objective_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObjectiveAssignee" (
    "id" TEXT NOT NULL,
    "objectiveId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "assignedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObjectiveAssignee_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Comment" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "authorId" TEXT NOT NULL,
    "goalId" TEXT,
    "objectiveId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Comment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StrategyHistory" (
    "id" TEXT NOT NULL,
    "strategyId" TEXT,
    "changeType" "ChangeType" NOT NULL,
    "changedFields" JSONB NOT NULL,
    "changedById" TEXT NOT NULL,
    "changedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "StrategyHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GoalHistory" (
    "id" TEXT NOT NULL,
    "goalId" TEXT,
    "changeType" "ChangeType" NOT NULL,
    "changedFields" JSONB NOT NULL,
    "changedById" TEXT NOT NULL,
    "changedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "GoalHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObjectiveHistory" (
    "id" TEXT NOT NULL,
    "objectiveId" TEXT,
    "changeType" "ChangeType" NOT NULL,
    "changedFields" JSONB NOT NULL,
    "changedById" TEXT NOT NULL,
    "changedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObjectiveHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AssessmentType" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AssessmentType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AssessmentTask" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "scope" TEXT NOT NULL,
    "businessUnitId" TEXT,
    "assessmentTypeId" TEXT,
    "assignedToId" TEXT,
    "assignedById" TEXT NOT NULL,
    "assignedAt" TIMESTAMP(3),
    "selfAssignedAt" TIMESTAMP(3),
    "unifiedType" "UnifiedAssessmentType" NOT NULL DEFAULT 'RISK_DISCOVERY',
    "entityId" TEXT,
    "entityType" TEXT,
    "status" "AssessmentTaskStatus" NOT NULL DEFAULT 'PENDING',
    "priority" TEXT NOT NULL DEFAULT 'MEDIUM',
    "dueDate" TIMESTAMP(3),
    "startedAt" TIMESTAMP(3),
    "completedAt" TIMESTAMP(3),
    "risksIdentified" INTEGER NOT NULL DEFAULT 0,
    "summary" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AssessmentTask_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskMatrixTemplate" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "dimensionCount" INTEGER NOT NULL DEFAULT 2,
    "gridSize" INTEGER NOT NULL DEFAULT 5,
    "outputScaleMax" DECIMAL(10,4) NOT NULL,
    "currentVersionId" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskMatrixTemplate_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskMatrixVersion" (
    "id" TEXT NOT NULL,
    "templateId" TEXT NOT NULL,
    "versionNumber" INTEGER NOT NULL,
    "scales" JSONB NOT NULL,
    "thresholds" JSONB NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT false,
    "publishedAt" TIMESTAMP(3),
    "publishedBy" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RiskMatrixVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BusinessUnit" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "code" TEXT,
    "parentId" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BusinessUnit_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Person" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT,
    "jobTitle" TEXT,
    "businessUnitId" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Person_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BusinessUnitFramework" (
    "id" TEXT NOT NULL,
    "businessUnitId" TEXT NOT NULL,
    "frameworkId" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "assignedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "assignedById" TEXT,

    CONSTRAINT "BusinessUnitFramework_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PasswordResetToken" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "token" TEXT NOT NULL,
    "expires" TIMESTAMP(3) NOT NULL,
    "used" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PasswordResetToken_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Risk" (
    "id" TEXT NOT NULL,
    "identifier" TEXT,
    "organizationId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "affectedSystems" TEXT,
    "severity" "Severity" NOT NULL,
    "status" "RiskStatus" NOT NULL DEFAULT 'OPEN',
    "createdById" TEXT,
    "templateId" TEXT,
    "findingSource" "RiskFindingSource",
    "cveId" TEXT,
    "discoveryDate" TIMESTAMP(3),
    "technicalDetails" TEXT,
    "itOwnerId" TEXT,
    "businessOwnerId" TEXT,
    "assignedAt" TIMESTAMP(3),
    "assignedById" TEXT,
    "assetCriticality" "AssetCriticality" NOT NULL DEFAULT 'MEDIUM',
    "nextAuditDate" TIMESTAMP(3),
    "impactScore" INTEGER NOT NULL DEFAULT 0,
    "impactScoreCalculatedAt" TIMESTAMP(3),
    "businessImpactStatement" TEXT,
    "impactStatementManuallyEdited" BOOLEAN NOT NULL DEFAULT false,
    "impactStatementGeneratedAt" TIMESTAMP(3),
    "remediationVerifiedById" TEXT,
    "remediationVerificationComments" TEXT,
    "initialAccessVectorId" TEXT,
    "inherentLikelihood" DECIMAL(10,4),
    "inherentImpact" DECIMAL(10,4),
    "inherentExposure" DECIMAL(10,4),
    "inherentScore" DECIMAL(10,4),
    "inherentScoreLabel" TEXT,
    "residualLikelihood" DECIMAL(10,4),
    "residualImpact" DECIMAL(10,4),
    "residualExposure" DECIMAL(10,4),
    "residualScore" DECIMAL(10,4),
    "residualScoreLabel" TEXT,
    "matrixVersionId" TEXT,
    "useManualScore" BOOLEAN NOT NULL DEFAULT false,
    "manualLikelihood" DECIMAL(10,4),
    "manualImpact" DECIMAL(10,4),
    "manualExposure" DECIMAL(10,4),
    "manualScore" DECIMAL(10,4),
    "manualScoreLabel" TEXT,
    "calculatedScore" DECIMAL(10,4),
    "calculatedScoreLabel" TEXT,
    "effectiveScore" DECIMAL(10,4),
    "effectiveScoreLabel" TEXT,
    "effectiveScoreSource" "EnterpriseRiskScoreSource",
    "reviewIntervalDays" INTEGER,
    "lastReviewedAt" TIMESTAMP(3),
    "nextReviewDue" TIMESTAMP(3),
    "acceptanceReReviewRequired" BOOLEAN NOT NULL DEFAULT false,
    "mitigatingControlsInPlace" TEXT,
    "preventativeControlsInPlace" TEXT,
    "mitigatingControlsNeeded" TEXT,
    "preventativeControlsNeeded" TEXT,
    "assessorId" TEXT,
    "assessmentCreatedAt" TIMESTAMP(3),
    "assessmentCreatedById" TEXT,
    "assessmentDueDate" TIMESTAMP(3),
    "assessmentSubmittedAt" TIMESTAMP(3),
    "assessmentReviewerId" TEXT,
    "assessmentReviewedAt" TIMESTAMP(3),
    "assessmentReviewNotes" TEXT,
    "assessmentRevisionCount" INTEGER NOT NULL DEFAULT 0,
    "sourceComplianceAssessmentId" TEXT,
    "businessUnitId" TEXT,
    "controlDomainId" TEXT,
    "assessmentId" TEXT,
    "sourceRiskAssessmentQuestionId" TEXT,
    "enterpriseRiskId" TEXT,
    "assessmentTaskId" TEXT,
    "discoveryProjectId" TEXT,
    "discoveryStatus" "RiskDiscoveryStatus",
    "acceptanceJustification" TEXT,
    "acceptedById" TEXT,
    "acceptedAt" TIMESTAMP(3),
    "acceptanceReviewDate" TIMESTAMP(3),
    "acceptanceCompensatingControls" TEXT,
    "vendorId" TEXT,
    "vendorAssessmentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "isToxic" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "Risk_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskEvidence" (
    "id" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "evidenceId" TEXT NOT NULL,
    "linkType" "RiskEvidenceLinkType" NOT NULL,
    "linkedById" TEXT NOT NULL,
    "linkedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RiskEvidence_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskStatusHistory" (
    "id" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "oldStatus" "RiskStatus" NOT NULL,
    "newStatus" "RiskStatus" NOT NULL,
    "reason" TEXT,
    "changedById" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "changedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RiskStatusHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskComment" (
    "id" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "comment" TEXT NOT NULL,
    "commentType" "CommentType" NOT NULL DEFAULT 'GENERAL',
    "authorId" TEXT,
    "organizationId" TEXT NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskComment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskAssessmentProjectComment" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "projectId" TEXT NOT NULL,
    "authorId" TEXT,
    "content" TEXT NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskAssessmentProjectComment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RemediationOption" (
    "id" TEXT NOT NULL,
    "riskId" TEXT,
    "findingId" TEXT,
    "title" VARCHAR(200) NOT NULL,
    "description" TEXT NOT NULL,
    "approach" TEXT NOT NULL,
    "costEstimate" DECIMAL(12,2) NOT NULL,
    "timelineEstimate" VARCHAR(100) NOT NULL,
    "effortLevel" "EffortLevel" NOT NULL,
    "priority" "RemediationPriority" NOT NULL,
    "selectedStatus" "SelectionStatus",
    "selectedAt" TIMESTAMP(3),
    "selectedById" TEXT,
    "ownerId" TEXT,
    "createdById" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RemediationOption_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EnterpriseRisk" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "ownerId" TEXT,
    "matrixVersionId" TEXT,
    "useManualScore" BOOLEAN NOT NULL DEFAULT false,
    "manualLikelihood" DECIMAL(10,4),
    "manualImpact" DECIMAL(10,4),
    "manualScore" DECIMAL(10,4),
    "manualScoreLabel" TEXT,
    "effectiveScore" DECIMAL(10,4),
    "effectiveScoreLabel" TEXT,
    "effectiveScoreSource" "EnterpriseRiskScoreSource",
    "reviewIntervalDays" INTEGER,
    "lastReviewedAt" TIMESTAMP(3),
    "nextReviewDue" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EnterpriseRisk_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EnterpriseRiskSeveritySnapshot" (
    "id" TEXT NOT NULL,
    "enterpriseRiskId" TEXT NOT NULL,
    "score" DECIMAL(10,4),
    "scoreLabel" TEXT,
    "source" "EnterpriseRiskScoreSource" NOT NULL,
    "capturedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "EnterpriseRiskSeveritySnapshot_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EnterpriseRiskReview" (
    "id" TEXT NOT NULL,
    "enterpriseRiskId" TEXT NOT NULL,
    "reviewerId" TEXT NOT NULL,
    "reviewedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "notes" TEXT,

    CONSTRAINT "EnterpriseRiskReview_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Session" (
    "id" TEXT NOT NULL,
    "sessionToken" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "expires" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Session_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL,
    "name" TEXT,
    "email" TEXT,
    "emailVerified" TIMESTAMP(3),
    "image" TEXT,
    "hashedPassword" TEXT,
    "organizationId" TEXT NOT NULL,
    "platformRole" "UserRole",
    "businessUnitId" TEXT,
    "assignedFrameworks" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "VerificationToken" (
    "identifier" TEXT NOT NULL,
    "token" TEXT NOT NULL,
    "expires" TIMESTAMP(3) NOT NULL
);

-- CreateTable
CREATE TABLE "RiskTemplate" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "category" "RiskTemplateCategory" NOT NULL,
    "description" TEXT NOT NULL,
    "prePopulatedDomains" TEXT[],
    "evidenceGuidance" TEXT NOT NULL,
    "severityDefault" "Severity" NOT NULL,
    "affectedSystemsGuidance" TEXT,
    "organizationId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskTemplate_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EvidenceRequest" (
    "id" TEXT NOT NULL,
    "recipientUserId" TEXT NOT NULL,
    "requestedById" TEXT NOT NULL,
    "controlTaxonomyIds" TEXT[],
    "dueDate" TIMESTAMP(3) NOT NULL,
    "instructions" TEXT NOT NULL,
    "frameworkCode" TEXT,
    "status" "EvidenceRequestStatus" NOT NULL DEFAULT 'PENDING',
    "evidenceId" TEXT,
    "organizationId" TEXT NOT NULL,
    "fulfilledAt" TIMESTAMP(3),
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EvidenceRequest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FrameworkCoverage" (
    "id" TEXT NOT NULL,
    "frameworkId" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "businessUnitId" TEXT,
    "coveragePercentage" DECIMAL(5,2) NOT NULL,
    "satisfiedControlsCount" INTEGER NOT NULL,
    "totalControlsCount" INTEGER NOT NULL,
    "lastCalculatedAt" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FrameworkCoverage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CoverageHistory" (
    "id" TEXT NOT NULL,
    "frameworkId" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "businessUnitId" TEXT,
    "coveragePercentage" DECIMAL(5,2) NOT NULL,
    "satisfiedControlsCount" INTEGER NOT NULL,
    "totalControlsCount" INTEGER NOT NULL,
    "snapshotDate" DATE NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CoverageHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "IdentifierSequence" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "prefix" TEXT NOT NULL,
    "year" INTEGER NOT NULL,
    "lastSequence" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "IdentifierSequence_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Finding" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "source" "FindingSource" NOT NULL,
    "severity" "Severity" NOT NULL,
    "severityLabel" TEXT,
    "matrixVersionId" TEXT,
    "inherentLikelihood" DECIMAL(10,4),
    "inherentImpact" DECIMAL(10,4),
    "inherentExposure" DECIMAL(10,4),
    "inherentScore" DECIMAL(10,4),
    "residualLikelihood" DECIMAL(10,4),
    "residualImpact" DECIMAL(10,4),
    "residualExposure" DECIMAL(10,4),
    "residualScore" DECIMAL(10,4),
    "residualScoreLabel" TEXT,
    "residualEliminated" BOOLEAN NOT NULL DEFAULT false,
    "controlDomainId" TEXT,
    "initialAccessVectorId" TEXT,
    "status" "FindingStatus" NOT NULL DEFAULT 'NEW',
    "cveId" TEXT,
    "discoveryDate" TIMESTAMP(3),
    "technicalDetails" TEXT,
    "affectedAssets" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "evidenceIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "assigneeId" TEXT,
    "duplicateOfId" TEXT,
    "enterpriseRiskId" TEXT,
    "createdBy" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "triagedBy" TEXT,
    "triagedAt" TIMESTAMP(3),
    "dueDate" TIMESTAMP(3),
    "slaBreached" BOOLEAN NOT NULL DEFAULT false,
    "closedAt" TIMESTAMP(3),
    "vendorId" TEXT,
    "vendorAssessmentId" TEXT,
    "questionnaireResponseId" TEXT,
    "sourceMaturityAssessmentId" TEXT,
    "sourceMaturityDomainId" TEXT,
    "sourceComplianceAssessmentId" TEXT,
    "sourceRiskAssessmentQuestionId" TEXT,
    "discoveryProjectId" TEXT,
    "discoveryStatus" "RiskDiscoveryStatus",
    "isToxic" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "Finding_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskAssessment" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "context" TEXT,
    "riskCategory" TEXT,
    "affectedSystems" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "likelihoodValue" DECIMAL(10,4),
    "impactValue" DECIMAL(10,4),
    "exposureValue" DECIMAL(10,4),
    "inherentScore" DECIMAL(10,4),
    "inherentScoreLabel" TEXT,
    "treatment" "TreatmentType",
    "ownerId" TEXT,
    "status" "AssessmentStatus" NOT NULL DEFAULT 'DRAFT',
    "businessOwnerId" TEXT,
    "businessUnitId" TEXT,
    "performedById" TEXT,
    "overallSeverityScore" INTEGER,
    "overallSeverityLabel" TEXT,
    "riskOwnerId" TEXT,
    "findingId" TEXT,
    "assessmentTypeId" TEXT,
    "matrixVersionId" TEXT,
    "createdBy" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "approvedBy" TEXT,
    "approvedAt" TIMESTAMP(3),

    CONSTRAINT "RiskAssessment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskScenario" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "order" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskScenario_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskRegisterEntry" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "status" "RiskRegisterStatus" NOT NULL DEFAULT 'OPEN',
    "treatmentPlan" TEXT,
    "slaDueDate" TIMESTAMP(3),
    "ownerId" TEXT NOT NULL,
    "assessmentId" TEXT,
    "riskId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "closedAt" TIMESTAMP(3),
    "closedBy" TEXT,

    CONSTRAINT "RiskRegisterEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskRegisterStatusHistory" (
    "id" TEXT NOT NULL,
    "entryId" TEXT NOT NULL,
    "oldStatus" "RiskRegisterStatus" NOT NULL,
    "newStatus" "RiskRegisterStatus" NOT NULL,
    "comment" TEXT,
    "changedById" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "changedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RiskRegisterStatusHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskControlLink" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "controlId" TEXT NOT NULL,
    "linkType" "RiskControlLinkType" NOT NULL,
    "notes" VARCHAR(500),
    "createdById" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskControlLink_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FindingControlLink" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "findingId" TEXT NOT NULL,
    "controlId" TEXT NOT NULL,
    "linkType" "FindingControlLinkType" NOT NULL,
    "notes" VARCHAR(500),
    "createdById" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FindingControlLink_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FindingComment" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "findingId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FindingComment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FindingEvidence" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "findingId" TEXT NOT NULL,
    "evidenceId" TEXT NOT NULL,
    "attachedById" TEXT NOT NULL,
    "attachedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "notes" VARCHAR(500),

    CONSTRAINT "FindingEvidence_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskAssessmentQuestionnaire" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "riskAssessmentProjectId" TEXT NOT NULL,
    "templateId" TEXT,
    "templateName" TEXT NOT NULL,
    "defaultInterviewees" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskAssessmentQuestionnaire_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskAssessmentSection" (
    "id" TEXT NOT NULL,
    "questionnaireId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "order" INTEGER NOT NULL DEFAULT 0,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskAssessmentSection_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskAssessmentQuestion" (
    "id" TEXT NOT NULL,
    "sectionId" TEXT NOT NULL,
    "number" TEXT,
    "text" TEXT NOT NULL,
    "helpText" TEXT,
    "isCustom" BOOLEAN NOT NULL DEFAULT false,
    "templateQuestionId" TEXT,
    "standardControlId" TEXT,
    "organizationalControlId" TEXT,
    "unresolvedReference" TEXT,
    "status" "RiskQuestionStatus",
    "notes" TEXT,
    "interviewees" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "order" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskAssessmentQuestion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskAssessmentQuestionEvidence" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "questionId" TEXT NOT NULL,
    "evidenceId" TEXT NOT NULL,
    "attachedById" TEXT NOT NULL,
    "attachedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RiskAssessmentQuestionEvidence_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskThreatStep" (
    "id" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "techniqueId" TEXT NOT NULL,
    "stepOrder" INTEGER NOT NULL DEFAULT 0,
    "notes" VARCHAR(500),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RiskThreatStep_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FindingThreatStep" (
    "id" TEXT NOT NULL,
    "findingId" TEXT NOT NULL,
    "techniqueId" TEXT NOT NULL,
    "stepOrder" INTEGER NOT NULL DEFAULT 0,
    "notes" VARCHAR(500),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "FindingThreatStep_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FindingThreatObjective" (
    "id" TEXT NOT NULL,
    "findingId" TEXT NOT NULL,
    "techniqueId" TEXT NOT NULL,
    "notes" VARCHAR(500),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "FindingThreatObjective_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskThreatObjective" (
    "id" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "techniqueId" TEXT NOT NULL,
    "notes" VARCHAR(500),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RiskThreatObjective_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskTreatment" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "treatmentType" "TreatmentDecision" NOT NULL,
    "justification" TEXT NOT NULL,
    "detail" TEXT,
    "assignedToId" TEXT,
    "treatmentBusinessUnitId" TEXT,
    "targetCompletionDate" TIMESTAMP(3),
    "actionStatus" "TreatmentActionStatus" NOT NULL DEFAULT 'NOT_STARTED',
    "slaDays" INTEGER,
    "dueDate" TIMESTAMP(3),
    "slaBreached" BOOLEAN NOT NULL DEFAULT false,
    "atRiskNotifiedAt" TIMESTAMP(3),
    "decidedById" TEXT NOT NULL,
    "decidedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" TIMESTAMP(3),
    "completedById" TEXT,
    "residualLikelihood" DECIMAL(10,4),
    "residualImpact" DECIMAL(10,4),
    "residualExposure" DECIMAL(10,4),
    "residualScore" DECIMAL(10,4),
    "residualScoreLabel" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskTreatment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EmailQueue" (
    "id" TEXT NOT NULL,
    "to" TEXT NOT NULL,
    "subject" TEXT NOT NULL,
    "htmlContent" TEXT NOT NULL,
    "textContent" TEXT,
    "emailType" "EmailType" NOT NULL,
    "relatedEntityType" TEXT,
    "relatedEntityId" TEXT,
    "status" "EmailQueueStatus" NOT NULL DEFAULT 'PENDING',
    "retryCount" INTEGER NOT NULL DEFAULT 0,
    "maxRetries" INTEGER NOT NULL DEFAULT 3,
    "lastRetryAt" TIMESTAMP(3),
    "sentAt" TIMESTAMP(3),
    "error" TEXT,
    "organizationId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EmailQueue_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MitreTactic" (
    "id" TEXT NOT NULL,
    "externalId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "shortName" TEXT NOT NULL,
    "killChainOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MitreTactic_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MitreTechnique" (
    "id" TEXT NOT NULL,
    "externalId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "isSubTechnique" BOOLEAN NOT NULL DEFAULT false,
    "parentId" TEXT,
    "detection" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MitreTechnique_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MitreTacticTechnique" (
    "id" TEXT NOT NULL,
    "tacticId" TEXT NOT NULL,
    "techniqueId" TEXT NOT NULL,

    CONSTRAINT "MitreTacticTechnique_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MitreSyncMetadata" (
    "id" TEXT NOT NULL,
    "lastSyncAt" TIMESTAMP(3) NOT NULL,
    "version" TEXT,
    "tacticsCount" INTEGER NOT NULL DEFAULT 0,
    "techniquesCount" INTEGER NOT NULL DEFAULT 0,
    "subTechniquesCount" INTEGER NOT NULL DEFAULT 0,
    "syncStatus" "MitreSyncStatus" NOT NULL DEFAULT 'SUCCESS',
    "errorMessage" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MitreSyncMetadata_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrganizationalControl" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "localControlId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "objective" TEXT,
    "family" TEXT,
    "controlType" "ControlType" NOT NULL DEFAULT 'PREVENTIVE',
    "nature" "ControlNature",
    "automationLevel" "AutomationLevel",
    "status" "OrgControlStatus" NOT NULL DEFAULT 'NOT_IMPLEMENTED',
    "implementationNarrative" TEXT,
    "scope" TEXT,
    "frequency" "ControlFrequency",
    "procedureRunbookLink" TEXT,
    "lastTestedDate" TIMESTAMP(3),
    "lastTestResult" "TestResult",
    "nextTestDueDate" TIMESTAMP(3),
    "version" INTEGER NOT NULL DEFAULT 1,
    "reviewCycleMonths" INTEGER,
    "retirementDate" TIMESTAMP(3),
    "createdById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "OrganizationalControl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrgControlFrameworkMapping" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "orgControlId" TEXT NOT NULL,
    "frameworkControlId" TEXT NOT NULL,
    "mappingType" "StandardMappingType" NOT NULL DEFAULT 'EQUIVALENT',
    "status" "MappingStatus" NOT NULL DEFAULT 'CONFIRMED',
    "confidence" INTEGER NOT NULL DEFAULT 100,
    "derivedVia" JSONB,
    "notes" VARCHAR(500),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT,
    "reviewedById" TEXT,
    "reviewedAt" TIMESTAMP(3),

    CONSTRAINT "OrgControlFrameworkMapping_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrgControlAssignment" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "orgControlId" TEXT NOT NULL,
    "personId" TEXT NOT NULL,
    "role" "AssignmentRole" NOT NULL,
    "assignedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "assignedById" TEXT,

    CONSTRAINT "OrgControlAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrgControlEvidenceRequirement" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "orgControlId" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "artifactType" "EvidenceArtifactType" NOT NULL,
    "required" BOOLEAN NOT NULL DEFAULT true,
    "ownerId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "OrgControlEvidenceRequirement_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrgControlEvidence" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "orgControlId" TEXT NOT NULL,
    "evidenceId" TEXT NOT NULL,
    "evidenceRequirementId" TEXT,
    "testRecordId" TEXT,
    "periodCovered" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT,

    CONSTRAINT "OrgControlEvidence_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrgControlTestRecord" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "orgControlId" TEXT NOT NULL,
    "testedById" TEXT NOT NULL,
    "testedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "result" "TestResult" NOT NULL,
    "findings" TEXT,
    "nextDueDate" TIMESTAMP(3),

    CONSTRAINT "OrgControlTestRecord_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrgControlDeficiency" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "testRecordId" TEXT NOT NULL,
    "orgControlId" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "severity" "DeficiencySeverity" NOT NULL,
    "remediationStatus" "RemediationStatus" NOT NULL DEFAULT 'OPEN',
    "remediationOwnerId" TEXT,
    "remediationDueDate" TIMESTAMP(3),
    "remediationNotes" TEXT,
    "resolvedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "OrgControlDeficiency_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrgControlException" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "orgControlId" TEXT NOT NULL,
    "status" "ControlExceptionStatus" NOT NULL DEFAULT 'PENDING',
    "justification" TEXT NOT NULL,
    "compensatingControls" TEXT,
    "compensatingOrgControlId" TEXT,
    "requestedById" TEXT NOT NULL,
    "requestedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "approvedById" TEXT,
    "approvedAt" TIMESTAMP(3),
    "approvalNotes" TEXT,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "renewalCount" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "OrgControlException_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrgControlDependency" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "parentOrgControlId" TEXT NOT NULL,
    "childOrgControlId" TEXT,
    "externalDependency" TEXT,
    "externalType" TEXT,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "OrgControlDependency_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskOrganizationalControl" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "organizationalControlId" TEXT NOT NULL,
    "role" "RiskOrgControlRole" NOT NULL,
    "notes" VARCHAR(500),
    "createdById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskOrganizationalControl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FindingOrganizationalControl" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "findingId" TEXT NOT NULL,
    "organizationalControlId" TEXT NOT NULL,
    "role" "RiskOrgControlRole" NOT NULL,
    "notes" VARCHAR(500),
    "createdById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FindingOrganizationalControl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Standard" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "ownerId" TEXT,
    "effectiveDate" TIMESTAMP(3) NOT NULL,
    "reviewCycleMonths" INTEGER NOT NULL DEFAULT 12,
    "status" "StandardStatus" NOT NULL DEFAULT 'DRAFT',
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "Standard_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StandardControl" (
    "id" TEXT NOT NULL,
    "standardId" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "criticality" "StandardControlCriticality" NOT NULL DEFAULT 'MEDIUM',
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "StandardControl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StandardControlMapping" (
    "id" TEXT NOT NULL,
    "standardControlId" TEXT NOT NULL,
    "controlId" TEXT NOT NULL,
    "mappingType" "StandardMappingType" NOT NULL DEFAULT 'EQUIVALENT',
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT,

    CONSTRAINT "StandardControlMapping_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FrameworkControlMapping" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "sourceControlId" TEXT NOT NULL,
    "targetControlId" TEXT NOT NULL,
    "mappingType" "FrameworkMappingType" NOT NULL DEFAULT 'EQUIVALENT',
    "confidence" INTEGER NOT NULL DEFAULT 100,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "FrameworkControlMapping_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ControlException" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "standardControlId" TEXT NOT NULL,
    "status" "ControlExceptionStatus" NOT NULL DEFAULT 'PENDING',
    "justification" TEXT NOT NULL,
    "compensatingControls" TEXT,
    "requestedById" TEXT NOT NULL,
    "requestedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "approvedById" TEXT,
    "approvedAt" TIMESTAMP(3),
    "approvalNotes" TEXT,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "renewalCount" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ControlException_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MaturityFramework" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT,
    "type" "MaturityFrameworkType" NOT NULL,
    "name" TEXT NOT NULL,
    "version" TEXT NOT NULL,
    "description" TEXT,
    "minLevel" INTEGER NOT NULL,
    "maxLevel" INTEGER NOT NULL,
    "scoringLevels" JSONB NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "isSystemTemplate" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MaturityFramework_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MaturityDomain" (
    "id" TEXT NOT NULL,
    "frameworkId" TEXT NOT NULL,
    "parentId" TEXT,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "level" "AssessmentDepth" NOT NULL,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "testInstructions" TEXT,
    "acceptanceCriteria" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MaturityDomain_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MaturityAssessment" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "frameworkId" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "executiveStatement" TEXT,
    "execSummaryLayout" JSONB,
    "assessmentDepth" "AssessmentDepth" NOT NULL DEFAULT 'FUNCTION',
    "assessmentMode" "AssessmentMode" NOT NULL DEFAULT 'SELF',
    "scoringScale" "MaturityScoringScale",
    "status" "MaturityAssessmentStatus" NOT NULL DEFAULT 'DRAFT',
    "overallLevel" INTEGER,
    "overallScore" DECIMAL(5,2),
    "targetLevel" INTEGER,
    "targetDate" TIMESTAMP(3),
    "ownerId" TEXT NOT NULL,
    "businessUnitId" TEXT,
    "submittedAt" TIMESTAMP(3),
    "submittedBy" TEXT,
    "approvedAt" TIMESTAMP(3),
    "approvedBy" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MaturityAssessment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MaturityDomainScore" (
    "id" TEXT NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "domainId" TEXT NOT NULL,
    "currentLevel" INTEGER,
    "isNotApplicable" BOOLEAN NOT NULL DEFAULT false,
    "targetLevel" INTEGER,
    "confidence" TEXT,
    "notes" TEXT,
    "evidenceLinks" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "assessedBy" TEXT,
    "assessedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MaturityDomainScore_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AssessorAssignment" (
    "id" TEXT NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "assignedDomains" TEXT[],
    "status" "AssessorAssignmentStatus" NOT NULL DEFAULT 'PENDING',
    "assignedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "submittedAt" TIMESTAMP(3),

    CONSTRAINT "AssessorAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MaturitySnapshot" (
    "id" TEXT NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "snapshotDate" DATE NOT NULL,
    "overallLevel" INTEGER NOT NULL,
    "overallScore" DECIMAL(5,2) NOT NULL,
    "domainScores" JSONB NOT NULL,
    "triggeredBy" TEXT NOT NULL,
    "reason" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MaturitySnapshot_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MaturityQuestion" (
    "id" TEXT NOT NULL,
    "frameworkId" TEXT NOT NULL,
    "domainId" TEXT,
    "organizationId" TEXT,
    "questionText" TEXT NOT NULL,
    "guidanceText" TEXT,
    "answerType" TEXT NOT NULL,
    "weight" DECIMAL(3,2) NOT NULL DEFAULT 1.0,
    "isOfficial" BOOLEAN NOT NULL DEFAULT false,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "testInstructions" TEXT,
    "acceptanceCriteria" TEXT,
    "practiceCode" TEXT,
    "practiceLevel" INTEGER,
    "answerOptions" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MaturityQuestion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MaturityQuestionResponse" (
    "id" TEXT NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "questionId" TEXT NOT NULL,
    "answer" TEXT,
    "scaleValue" INTEGER,
    "isPerformed" BOOLEAN,
    "evidenceIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "notes" TEXT,
    "interviewee" TEXT,
    "answeredBy" TEXT NOT NULL,
    "answeredAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MaturityQuestionResponse_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ComplianceAssessment" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "frameworkId" TEXT NOT NULL,
    "businessUnitId" TEXT,
    "identifier" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "executiveStatement" TEXT,
    "execSummaryLayout" JSONB,
    "status" "ComplianceAssessmentStatus" NOT NULL DEFAULT 'DRAFT',
    "baseline" TEXT,
    "totalControls" INTEGER NOT NULL DEFAULT 0,
    "compliantCount" INTEGER NOT NULL DEFAULT 0,
    "nonCompliantCount" INTEGER NOT NULL DEFAULT 0,
    "partialCount" INTEGER NOT NULL DEFAULT 0,
    "notApplicableCount" INTEGER NOT NULL DEFAULT 0,
    "notAssessedCount" INTEGER NOT NULL DEFAULT 0,
    "complianceScore" DECIMAL(5,2),
    "ownerId" TEXT NOT NULL,
    "assessorId" TEXT,
    "submittedAt" TIMESTAMP(3),
    "submittedById" TEXT,
    "approvedAt" TIMESTAMP(3),
    "approvedById" TEXT,
    "targetCompletionDate" TIMESTAMP(3),
    "dueDate" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ComplianceAssessment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ControlAssessmentScore" (
    "id" TEXT NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "controlId" TEXT NOT NULL,
    "status" "ComplianceStatus" NOT NULL DEFAULT 'NOT_ASSESSED',
    "notes" TEXT,
    "evidenceLinks" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "gapDescription" TEXT,
    "remediationPlan" TEXT,
    "remediationDueDate" TIMESTAMP(3),
    "assessedById" TEXT,
    "assessedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ControlAssessmentScore_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskAssessmentProject" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "subject" TEXT NOT NULL,
    "description" TEXT,
    "executiveStatement" TEXT,
    "execSummaryLayout" JSONB,
    "matrixVersionId" TEXT,
    "assigneeId" TEXT,
    "createdById" TEXT NOT NULL,
    "riskOwnerId" TEXT,
    "status" "AssessmentProjectStatus" NOT NULL DEFAULT 'IN_PROGRESS',
    "dueDate" TIMESTAMP(3) NOT NULL,
    "submittedAt" TIMESTAMP(3),
    "reviewerId" TEXT,
    "reviewedAt" TIMESTAMP(3),
    "rejectionNotes" TEXT,
    "parentAssessmentId" TEXT,
    "reassessmentDueDate" TIMESTAMP(3),
    "linkedAssetId" TEXT,
    "linkedBusinessProcessId" TEXT,
    "inheritedLossMinimum" DECIMAL(14,2),
    "inheritedLossProbable" DECIMAL(14,2),
    "inheritedLossMaximum" DECIMAL(14,2),
    "inheritedLossSnapshotAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RiskAssessmentProject_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Vendor" (
    "id" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "category" TEXT,
    "status" "VendorStatus" NOT NULL DEFAULT 'ACTIVE',
    "riskTier" "VendorRiskTier",
    "nextReviewDate" TIMESTAMP(3),
    "reviewDateOverridden" BOOLEAN NOT NULL DEFAULT false,
    "reviewOverrideReason" TEXT,
    "primaryContactName" TEXT,
    "primaryContactEmail" TEXT,
    "businessUnitId" TEXT,
    "itOwnerId" TEXT,
    "businessOwnerId" TEXT,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "Vendor_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "VendorAssessment" (
    "id" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "vendorId" TEXT NOT NULL,
    "executiveStatement" TEXT,
    "execSummaryLayout" JSONB,
    "title" TEXT NOT NULL,
    "dueDate" TIMESTAMP(3),
    "status" "VendorAssessmentStatus" NOT NULL DEFAULT 'DRAFT',
    "statusChangedAt" TIMESTAMP(3),
    "assessorId" TEXT,
    "riskScore" INTEGER,
    "recommendation" "VendorAssessmentRecommendation",
    "conditions" TEXT,
    "rejectionReason" TEXT,
    "summary" TEXT,
    "completedAt" TIMESTAMP(3),
    "completedById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "VendorAssessment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "VendorAssessmentComment" (
    "id" TEXT NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "authorId" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VendorAssessmentComment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "QuestionnaireTemplate" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "isSystemTemplate" BOOLEAN NOT NULL DEFAULT false,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "version" INTEGER NOT NULL DEFAULT 1,
    "usageType" "QuestionnaireUsageType" NOT NULL DEFAULT 'VENDOR_ASSESSMENT',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "QuestionnaireTemplate_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "QuestionnaireSection" (
    "id" TEXT NOT NULL,
    "templateId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "QuestionnaireSection_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "QuestionnaireQuestion" (
    "id" TEXT NOT NULL,
    "sectionId" TEXT NOT NULL,
    "questionText" TEXT NOT NULL,
    "helpText" TEXT,
    "questionType" "QuestionType" NOT NULL,
    "isRequired" BOOLEAN NOT NULL DEFAULT false,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "isLongText" BOOLEAN NOT NULL DEFAULT false,
    "number" TEXT,
    "standardControlId" TEXT,
    "organizationalControlId" TEXT,
    "unresolvedReference" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "QuestionnaireQuestion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "QuestionChoice" (
    "id" TEXT NOT NULL,
    "questionId" TEXT NOT NULL,
    "choiceText" TEXT NOT NULL,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "isConcerning" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "QuestionChoice_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AssessmentQuestionnaire" (
    "id" TEXT NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "templateId" TEXT NOT NULL,
    "status" "QuestionnaireStatus" NOT NULL DEFAULT 'DRAFT',
    "recipientEmail" TEXT,
    "sentAt" TIMESTAMP(3),
    "sentById" TEXT,
    "accessToken" TEXT,
    "tokenExpiresAt" TIMESTAMP(3),
    "viewedAt" TIMESTAMP(3),
    "startedAt" TIMESTAMP(3),
    "completedAt" TIMESTAMP(3),
    "customMessage" TEXT,
    "overallScore" DOUBLE PRECISION,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AssessmentQuestionnaire_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "QuestionnaireResponse" (
    "id" TEXT NOT NULL,
    "questionnaireId" TEXT NOT NULL,
    "questionId" TEXT NOT NULL,
    "textResponse" TEXT,
    "selectedChoiceId" TEXT,
    "fileUrl" TEXT,
    "fileName" TEXT,
    "isPreFilled" BOOLEAN NOT NULL DEFAULT false,
    "preFilledFromId" TEXT,
    "wasModified" BOOLEAN NOT NULL DEFAULT false,
    "score" "ResponseScore",
    "scoreComment" TEXT,
    "scoredAt" TIMESTAMP(3),
    "scoredById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "QuestionnaireResponse_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "QuestionnaireReminder" (
    "id" TEXT NOT NULL,
    "questionnaireId" TEXT NOT NULL,
    "sentAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "recipientEmail" TEXT NOT NULL,
    "success" BOOLEAN NOT NULL DEFAULT true,
    "failureReason" TEXT,

    CONSTRAINT "QuestionnaireReminder_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "QuestionnaireSettings" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "firstReminderDays" INTEGER NOT NULL DEFAULT 7,
    "followUpIntervalDays" INTEGER NOT NULL DEFAULT 7,
    "maxReminders" INTEGER NOT NULL DEFAULT 3,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "QuestionnaireSettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BIAConfiguration" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "scoreScaleMin" INTEGER NOT NULL DEFAULT 1,
    "scoreScaleMax" INTEGER NOT NULL DEFAULT 5,
    "tierThresholds" JSONB NOT NULL DEFAULT '[]',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BIAConfiguration_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BIAImpactCategory" (
    "id" TEXT NOT NULL,
    "configurationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "weight" DOUBLE PRECISION NOT NULL DEFAULT 25,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BIAImpactCategory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BIATierDefinition" (
    "id" TEXT NOT NULL,
    "configurationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "tierLevel" INTEGER NOT NULL,
    "rtoText" TEXT NOT NULL,
    "rpoText" TEXT NOT NULL,
    "colorHex" TEXT NOT NULL DEFAULT '#EF4444',
    "description" TEXT,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BIATierDefinition_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BIATierCriteria" (
    "id" TEXT NOT NULL,
    "categoryId" TEXT NOT NULL,
    "tierId" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BIATierCriteria_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BIATimePeriod" (
    "id" TEXT NOT NULL,
    "configurationId" TEXT NOT NULL,
    "label" TEXT NOT NULL,
    "durationMinutes" INTEGER NOT NULL,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BIATimePeriod_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BusinessFunction" (
    "id" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "BusinessFunction_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BusinessProcess" (
    "id" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "businessFunctionId" TEXT,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "executiveStatement" TEXT,
    "execSummaryLayout" JSONB,
    "status" "BusinessProcessStatus" NOT NULL DEFAULT 'ACTIVE',
    "ownerId" TEXT,
    "workaroundProcedure" TEXT,
    "assessmentStatus" "BIAAssessmentStatus" NOT NULL DEFAULT 'NOT_STARTED',
    "lastAssessedAt" TIMESTAMP(3),
    "lastAssessedById" TEXT,
    "calculatedTierId" TEXT,
    "overrideTierId" TEXT,
    "overrideJustification" TEXT,
    "overrideAt" TIMESTAMP(3),
    "overrideById" TEXT,
    "peakTimeDescription" TEXT,
    "peakDays" TEXT,
    "peakStartTime" TEXT,
    "peakEndTime" TEXT,
    "peopleDependencies" JSONB NOT NULL DEFAULT '[]',
    "facilitiesDependencies" JSONB NOT NULL DEFAULT '[]',
    "transportDependencies" JSONB NOT NULL DEFAULT '[]',
    "lossMinimum" DECIMAL(14,2),
    "lossProbable" DECIMAL(14,2),
    "lossMaximum" DECIMAL(14,2),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "BusinessProcess_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BIAImpactScore" (
    "id" TEXT NOT NULL,
    "processId" TEXT NOT NULL,
    "categoryId" TEXT NOT NULL,
    "score" INTEGER NOT NULL,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BIAImpactScore_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BIATimeImpactScore" (
    "id" TEXT NOT NULL,
    "processId" TEXT NOT NULL,
    "categoryId" TEXT NOT NULL,
    "timePeriodId" TEXT NOT NULL,
    "score" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BIATimeImpactScore_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BusinessProcessDependency" (
    "id" TEXT NOT NULL,
    "upstreamProcessId" TEXT NOT NULL,
    "downstreamProcessId" TEXT NOT NULL,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BusinessProcessDependency_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BusinessProcessVendor" (
    "id" TEXT NOT NULL,
    "processId" TEXT NOT NULL,
    "vendorId" TEXT NOT NULL,
    "notes" TEXT,
    "criticality" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BusinessProcessVendor_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BusinessProcessRisk" (
    "id" TEXT NOT NULL,
    "processId" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BusinessProcessRisk_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BIAAssessmentRequest" (
    "id" TEXT NOT NULL,
    "processId" TEXT NOT NULL,
    "requestedById" TEXT NOT NULL,
    "requestedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "dueDate" TIMESTAMP(3),
    "status" "BIAAssessmentRequestStatus" NOT NULL DEFAULT 'PENDING',
    "completedAt" TIMESTAMP(3),
    "message" TEXT,

    CONSTRAINT "BIAAssessmentRequest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AssetOwner" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT,
    "phone" TEXT,
    "department" TEXT,
    "title" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "AssetOwner_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Asset" (
    "id" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "type" "AssetType" NOT NULL,
    "status" "AssetStatus" NOT NULL DEFAULT 'ACTIVE',
    "description" TEXT,
    "ownerId" TEXT,
    "businessUnitId" TEXT,
    "calculatedTierId" TEXT,
    "lossMinimum" DECIMAL(14,2),
    "lossProbable" DECIMAL(14,2),
    "lossMaximum" DECIMAL(14,2),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "Asset_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BusinessProcessAsset" (
    "id" TEXT NOT NULL,
    "businessProcessId" TEXT NOT NULL,
    "assetId" TEXT NOT NULL,
    "dependencyType" TEXT,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT,

    CONSTRAINT "BusinessProcessAsset_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "HostnameConfig" (
    "id" TEXT NOT NULL,
    "hostname" TEXT NOT NULL,
    "mode" "HostnameMode" NOT NULL,
    "acmeEmail" TEXT,
    "certNotAfter" TIMESTAMP(3),
    "certSANs" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "hasCertFiles" BOOLEAN NOT NULL DEFAULT false,
    "lastAppliedAt" TIMESTAMP(3),
    "lastAppliedOk" BOOLEAN NOT NULL DEFAULT false,
    "lastApplyError" TEXT,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "updatedById" TEXT,

    CONSTRAINT "HostnameConfig_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SystemContingencyBIA" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "assetId" TEXT,
    "businessProcessId" TEXT,
    "status" "ContingencyBIAStatus" NOT NULL DEFAULT 'DRAFT',
    "hasBCP" "HasBCP",
    "completionDate" TIMESTAMP(3),
    "preparedById" TEXT,
    "overview" TEXT,
    "systemDescription" TEXT,
    "downtimeDrivers" TEXT,
    "alternateMeans" TEXT,
    "alternateStrategies" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "updatedById" TEXT,

    CONSTRAINT "SystemContingencyBIA_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContingencyProcess" (
    "id" TEXT NOT NULL,
    "biaId" TEXT NOT NULL,
    "businessProcessId" TEXT,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "mtdHours" INTEGER,
    "rtoHours" INTEGER,
    "rpoHours" INTEGER,
    "rpoNote" TEXT,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ContingencyProcess_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContingencyProcessImpact" (
    "id" TEXT NOT NULL,
    "processId" TEXT NOT NULL,
    "biaImpactCategoryId" TEXT NOT NULL,
    "level" "ContingencyImpactLevel" NOT NULL,

    CONSTRAINT "ContingencyProcessImpact_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContingencyResource" (
    "id" TEXT NOT NULL,
    "biaId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "platformOsVersion" TEXT,
    "description" TEXT,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "ContingencyResource_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContingencyRecoveryPriority" (
    "id" TEXT NOT NULL,
    "biaId" TEXT NOT NULL,
    "priority" INTEGER NOT NULL,
    "resourceName" TEXT NOT NULL,
    "component" TEXT,
    "rtoDescription" TEXT,
    "alternateStrategy" TEXT,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "ContingencyRecoveryPriority_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Engagement" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "clientName" TEXT NOT NULL,
    "sector" TEXT,
    "size" TEXT,
    "engagementWindow" TEXT,
    "consultancy" TEXT,
    "analystId" TEXT,
    "status" "EngagementStatus" NOT NULL DEFAULT 'SCOPING',
    "phase" "EngagementPhase" NOT NULL DEFAULT 'setup',
    "inScopeDomains" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "assessmentKind" "AssessmentKind" NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "createdById" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deliveredAt" TIMESTAMP(3),

    CONSTRAINT "Engagement_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EngagementSession" (
    "id" TEXT NOT NULL,
    "engagementId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "purpose" TEXT,
    "week" TEXT,
    "duration" TEXT,
    "attendees" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EngagementSession_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EngagementStakeholder" (
    "id" TEXT NOT NULL,
    "engagementId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "role" TEXT,
    "domain" TEXT,
    "raci" "RaciRole",
    "isReviewer" BOOLEAN NOT NULL DEFAULT false,
    "isApprover" BOOLEAN NOT NULL DEFAULT false,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EngagementStakeholder_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EngagementEvidenceRequest" (
    "id" TEXT NOT NULL,
    "engagementId" TEXT NOT NULL,
    "item" TEXT NOT NULL,
    "domain" TEXT,
    "status" "EngagementEvidenceStatus" NOT NULL DEFAULT 'REQUESTED',
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EngagementEvidenceRequest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Pathway" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "assessmentKind" "AssessmentKind",
    "assessmentId" TEXT,
    "name" TEXT NOT NULL,
    "verdict" TEXT,
    "narrative" TEXT,
    "blastRadius" TEXT,
    "createdById" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Pathway_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PathwayAssessmentLink" (
    "id" TEXT NOT NULL,
    "pathwayId" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "assessmentKind" "AssessmentKind" NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PathwayAssessmentLink_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PathwayFinding" (
    "id" TEXT NOT NULL,
    "pathwayId" TEXT NOT NULL,
    "findingId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PathwayFinding_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PathwayRisk" (
    "id" TEXT NOT NULL,
    "pathwayId" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PathwayRisk_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PathwayStep" (
    "id" TEXT NOT NULL,
    "pathwayId" TEXT NOT NULL,
    "order" INTEGER NOT NULL,
    "tactic" TEXT NOT NULL,
    "technique" TEXT NOT NULL,
    "mitreTid" TEXT,
    "findingId" TEXT,
    "riskId" TEXT,
    "note" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PathwayStep_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RiskFindingLink" (
    "id" TEXT NOT NULL,
    "riskId" TEXT NOT NULL,
    "findingId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RiskFindingLink_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActionPlanItem" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "assessmentKind" "AssessmentKind" NOT NULL,
    "assessmentId" TEXT NOT NULL,
    "title" VARCHAR(200) NOT NULL,
    "detail" TEXT,
    "ownerTeam" TEXT,
    "ownerId" TEXT,
    "effort" "EffortLevel" NOT NULL DEFAULT 'MEDIUM',
    "costEstimate" DECIMAL(12,2),
    "costBand" INTEGER,
    "timelineEstimate" TEXT NOT NULL DEFAULT '0–30 days',
    "riskReduction" INTEGER NOT NULL DEFAULT 3,
    "breaksPathway" BOOLEAN NOT NULL DEFAULT false,
    "createdById" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ActionPlanItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActionPlanItemFinding" (
    "id" TEXT NOT NULL,
    "actionPlanItemId" TEXT NOT NULL,
    "findingId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ActionPlanItemFinding_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PathwayStepMember" (
    "id" TEXT NOT NULL,
    "stepId" TEXT NOT NULL,
    "findingId" TEXT,
    "riskId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PathwayStepMember_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CompliancePlan" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "status" "CompliancePlanStatus" NOT NULL DEFAULT 'DRAFT',
    "ownerId" TEXT,
    "createdById" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CompliancePlan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CompliancePlanItem" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "planId" TEXT NOT NULL,
    "controlKind" "CompliancePlanControlKind" NOT NULL,
    "controlId" TEXT NOT NULL,
    "ownerId" TEXT,
    "status" "CompliancePlanItemStatus" NOT NULL DEFAULT 'OPEN',
    "targetDate" TIMESTAMP(3),
    "evidenceNeeded" TEXT,
    "notes" TEXT,
    "acceptanceCriteria" TEXT,
    "evidenceLinks" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "sourceKind" "CompliancePlanSourceKind",
    "sourceId" TEXT,
    "sourceSignature" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CompliancePlanItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "_ObjectiveLinkedEvidence" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ObjectiveLinkedEvidence_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ObjectiveLinkedRisks" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ObjectiveLinkedRisks_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ObjectiveLinkedControls" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ObjectiveLinkedControls_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_FindingAffectedBUs" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_FindingAffectedBUs_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE INDEX "Account_userId_idx" ON "Account"("userId");

-- CreateIndex
CREATE UNIQUE INDEX "Account_provider_providerAccountId_key" ON "Account"("provider", "providerAccountId");

-- CreateIndex
CREATE INDEX "AuditLog_organizationId_entityType_entityId_idx" ON "AuditLog"("organizationId", "entityType", "entityId");

-- CreateIndex
CREATE INDEX "AuditLog_organizationId_timestamp_idx" ON "AuditLog"("organizationId", "timestamp");

-- CreateIndex
CREATE INDEX "AuditLog_organizationId_userId_idx" ON "AuditLog"("organizationId", "userId");

-- CreateIndex
CREATE INDEX "AuditLog_timestamp_idx" ON "AuditLog"("timestamp");

-- CreateIndex
CREATE INDEX "AuditLog_entityId_timestamp_idx" ON "AuditLog"("entityId", "timestamp");

-- CreateIndex
CREATE INDEX "Control_frameworkId_idx" ON "Control"("frameworkId");

-- CreateIndex
CREATE INDEX "Control_frameworkId_isActive_idx" ON "Control"("frameworkId", "isActive");

-- CreateIndex
CREATE INDEX "Control_organizationId_frameworkId_idx" ON "Control"("organizationId", "frameworkId");

-- CreateIndex
CREATE INDEX "Control_organizationId_id_idx" ON "Control"("organizationId", "id");

-- CreateIndex
CREATE INDEX "Control_organizationId_idx" ON "Control"("organizationId");

-- CreateIndex
CREATE INDEX "Control_organizationId_isCustom_idx" ON "Control"("organizationId", "isCustom");

-- CreateIndex
CREATE INDEX "Control_parentControlId_idx" ON "Control"("parentControlId");

-- CreateIndex
CREATE UNIQUE INDEX "Control_frameworkId_controlId_key" ON "Control"("frameworkId", "controlId");

-- CreateIndex
CREATE UNIQUE INDEX "ControlDomain_code_key" ON "ControlDomain"("code");

-- CreateIndex
CREATE INDEX "ControlDomain_isActive_sortOrder_idx" ON "ControlDomain"("isActive", "sortOrder");

-- CreateIndex
CREATE INDEX "ControlDomain_sortOrder_idx" ON "ControlDomain"("sortOrder");

-- CreateIndex
CREATE INDEX "ControlDomainMapping_controlDomainId_frameworkCode_idx" ON "ControlDomainMapping"("controlDomainId", "frameworkCode");

-- CreateIndex
CREATE INDEX "ControlDomainMapping_controlDomainId_idx" ON "ControlDomainMapping"("controlDomainId");

-- CreateIndex
CREATE INDEX "ControlDomainMapping_frameworkCode_controlId_idx" ON "ControlDomainMapping"("frameworkCode", "controlId");

-- CreateIndex
CREATE UNIQUE INDEX "ControlDomainMapping_controlDomainId_frameworkCode_controlI_key" ON "ControlDomainMapping"("controlDomainId", "frameworkCode", "controlId");

-- CreateIndex
CREATE INDEX "Evidence_organizationId_idx" ON "Evidence"("organizationId");

-- CreateIndex
CREATE INDEX "Evidence_organizationId_isActive_idx" ON "Evidence"("organizationId", "isActive");

-- CreateIndex
CREATE INDEX "Evidence_organizationId_uploadedBy_idx" ON "Evidence"("organizationId", "uploadedBy");

-- CreateIndex
CREATE INDEX "Evidence_organizationId_deletedAt_idx" ON "Evidence"("organizationId", "deletedAt");

-- CreateIndex
CREATE INDEX "Evidence_uploadedBy_idx" ON "Evidence"("uploadedBy");

-- CreateIndex
CREATE INDEX "Evidence_organizationId_businessUnitId_idx" ON "Evidence"("organizationId", "businessUnitId");

-- CreateIndex
CREATE INDEX "EvidenceVersion_evidenceId_versionNumber_idx" ON "EvidenceVersion"("evidenceId", "versionNumber");

-- CreateIndex
CREATE INDEX "EvidenceVersion_evidenceId_idx" ON "EvidenceVersion"("evidenceId");

-- CreateIndex
CREATE UNIQUE INDEX "EvidenceVersion_evidenceId_versionNumber_key" ON "EvidenceVersion"("evidenceId", "versionNumber");

-- CreateIndex
CREATE INDEX "EvidenceControlDomain_controlDomainId_idx" ON "EvidenceControlDomain"("controlDomainId");

-- CreateIndex
CREATE INDEX "EvidenceControlDomain_evidenceId_idx" ON "EvidenceControlDomain"("evidenceId");

-- CreateIndex
CREATE UNIQUE INDEX "EvidenceControlDomain_evidenceId_controlDomainId_key" ON "EvidenceControlDomain"("evidenceId", "controlDomainId");

-- CreateIndex
CREATE INDEX "ControlDomainControl_controlDomainId_idx" ON "ControlDomainControl"("controlDomainId");

-- CreateIndex
CREATE INDEX "ControlDomainControl_controlId_idx" ON "ControlDomainControl"("controlId");

-- CreateIndex
CREATE UNIQUE INDEX "ControlDomainControl_controlDomainId_controlId_key" ON "ControlDomainControl"("controlDomainId", "controlId");

-- CreateIndex
CREATE INDEX "ControlDomainStandardControl_controlDomainId_idx" ON "ControlDomainStandardControl"("controlDomainId");

-- CreateIndex
CREATE INDEX "ControlDomainStandardControl_standardControlId_idx" ON "ControlDomainStandardControl"("standardControlId");

-- CreateIndex
CREATE UNIQUE INDEX "ControlDomainStandardControl_controlDomainId_standardContro_key" ON "ControlDomainStandardControl"("controlDomainId", "standardControlId");

-- CreateIndex
CREATE INDEX "ControlDomainMaturityDomain_controlDomainId_idx" ON "ControlDomainMaturityDomain"("controlDomainId");

-- CreateIndex
CREATE INDEX "ControlDomainMaturityDomain_maturityDomainId_idx" ON "ControlDomainMaturityDomain"("maturityDomainId");

-- CreateIndex
CREATE UNIQUE INDEX "ControlDomainMaturityDomain_controlDomainId_maturityDomainI_key" ON "ControlDomainMaturityDomain"("controlDomainId", "maturityDomainId");

-- CreateIndex
CREATE INDEX "Framework_code_idx" ON "Framework"("code");

-- CreateIndex
CREATE INDEX "Framework_isActive_idx" ON "Framework"("isActive");

-- CreateIndex
CREATE INDEX "Framework_organizationId_id_idx" ON "Framework"("organizationId", "id");

-- CreateIndex
CREATE INDEX "Framework_organizationId_idx" ON "Framework"("organizationId");

-- CreateIndex
CREATE INDEX "Framework_organizationId_isActive_idx" ON "Framework"("organizationId", "isActive");

-- CreateIndex
CREATE UNIQUE INDEX "Framework_organizationId_code_version_key" ON "Framework"("organizationId", "code", "version");

-- CreateIndex
CREATE INDEX "LoginAttempt_email_timestamp_idx" ON "LoginAttempt"("email", "timestamp");

-- CreateIndex
CREATE INDEX "LoginAttempt_ipAddress_timestamp_idx" ON "LoginAttempt"("ipAddress", "timestamp");

-- CreateIndex
CREATE UNIQUE INDEX "Organization_slug_key" ON "Organization"("slug");

-- CreateIndex
CREATE INDEX "Organization_active_idx" ON "Organization"("active");

-- CreateIndex
CREATE INDEX "Organization_slug_idx" ON "Organization"("slug");

-- CreateIndex
CREATE INDEX "OrganizationMembership_userId_idx" ON "OrganizationMembership"("userId");

-- CreateIndex
CREATE INDEX "OrganizationMembership_organizationId_idx" ON "OrganizationMembership"("organizationId");

-- CreateIndex
CREATE UNIQUE INDEX "OrganizationMembership_userId_organizationId_key" ON "OrganizationMembership"("userId", "organizationId");

-- CreateIndex
CREATE INDEX "Strategy_organizationId_idx" ON "Strategy"("organizationId");

-- CreateIndex
CREATE INDEX "Strategy_organizationId_status_idx" ON "Strategy"("organizationId", "status");

-- CreateIndex
CREATE INDEX "Goal_strategyId_idx" ON "Goal"("strategyId");

-- CreateIndex
CREATE INDEX "Goal_strategyId_sortOrder_idx" ON "Goal"("strategyId", "sortOrder");

-- CreateIndex
CREATE INDEX "Objective_goalId_idx" ON "Objective"("goalId");

-- CreateIndex
CREATE INDEX "Objective_goalId_sortOrder_idx" ON "Objective"("goalId", "sortOrder");

-- CreateIndex
CREATE INDEX "Objective_status_idx" ON "Objective"("status");

-- CreateIndex
CREATE INDEX "Objective_dueDate_idx" ON "Objective"("dueDate");

-- CreateIndex
CREATE INDEX "ObjectiveAssignee_objectiveId_idx" ON "ObjectiveAssignee"("objectiveId");

-- CreateIndex
CREATE INDEX "ObjectiveAssignee_userId_idx" ON "ObjectiveAssignee"("userId");

-- CreateIndex
CREATE UNIQUE INDEX "ObjectiveAssignee_objectiveId_userId_key" ON "ObjectiveAssignee"("objectiveId", "userId");

-- CreateIndex
CREATE INDEX "Comment_goalId_idx" ON "Comment"("goalId");

-- CreateIndex
CREATE INDEX "Comment_objectiveId_idx" ON "Comment"("objectiveId");

-- CreateIndex
CREATE INDEX "Comment_authorId_idx" ON "Comment"("authorId");

-- CreateIndex
CREATE INDEX "Comment_createdAt_idx" ON "Comment"("createdAt");

-- CreateIndex
CREATE INDEX "StrategyHistory_strategyId_changedAt_idx" ON "StrategyHistory"("strategyId", "changedAt");

-- CreateIndex
CREATE INDEX "StrategyHistory_changedById_idx" ON "StrategyHistory"("changedById");

-- CreateIndex
CREATE INDEX "GoalHistory_goalId_changedAt_idx" ON "GoalHistory"("goalId", "changedAt");

-- CreateIndex
CREATE INDEX "GoalHistory_changedById_idx" ON "GoalHistory"("changedById");

-- CreateIndex
CREATE INDEX "ObjectiveHistory_objectiveId_changedAt_idx" ON "ObjectiveHistory"("objectiveId", "changedAt");

-- CreateIndex
CREATE INDEX "ObjectiveHistory_changedById_idx" ON "ObjectiveHistory"("changedById");

-- CreateIndex
CREATE INDEX "AssessmentType_organizationId_isActive_idx" ON "AssessmentType"("organizationId", "isActive");

-- CreateIndex
CREATE UNIQUE INDEX "AssessmentType_organizationId_name_key" ON "AssessmentType"("organizationId", "name");

-- CreateIndex
CREATE INDEX "AssessmentTask_organizationId_status_idx" ON "AssessmentTask"("organizationId", "status");

-- CreateIndex
CREATE INDEX "AssessmentTask_organizationId_assignedToId_idx" ON "AssessmentTask"("organizationId", "assignedToId");

-- CreateIndex
CREATE INDEX "AssessmentTask_organizationId_dueDate_idx" ON "AssessmentTask"("organizationId", "dueDate");

-- CreateIndex
CREATE INDEX "AssessmentTask_organizationId_unifiedType_idx" ON "AssessmentTask"("organizationId", "unifiedType");

-- CreateIndex
CREATE INDEX "AssessmentTask_organizationId_entityType_entityId_idx" ON "AssessmentTask"("organizationId", "entityType", "entityId");

-- CreateIndex
CREATE UNIQUE INDEX "AssessmentTask_organizationId_identifier_key" ON "AssessmentTask"("organizationId", "identifier");

-- CreateIndex
CREATE UNIQUE INDEX "RiskMatrixTemplate_currentVersionId_key" ON "RiskMatrixTemplate"("currentVersionId");

-- CreateIndex
CREATE INDEX "RiskMatrixTemplate_organizationId_isActive_idx" ON "RiskMatrixTemplate"("organizationId", "isActive");

-- CreateIndex
CREATE UNIQUE INDEX "RiskMatrixTemplate_organizationId_name_key" ON "RiskMatrixTemplate"("organizationId", "name");

-- CreateIndex
CREATE INDEX "RiskMatrixVersion_templateId_isActive_idx" ON "RiskMatrixVersion"("templateId", "isActive");

-- CreateIndex
CREATE UNIQUE INDEX "RiskMatrixVersion_templateId_versionNumber_key" ON "RiskMatrixVersion"("templateId", "versionNumber");

-- CreateIndex
CREATE INDEX "BusinessUnit_organizationId_parentId_idx" ON "BusinessUnit"("organizationId", "parentId");

-- CreateIndex
CREATE INDEX "BusinessUnit_organizationId_isActive_idx" ON "BusinessUnit"("organizationId", "isActive");

-- CreateIndex
CREATE UNIQUE INDEX "BusinessUnit_organizationId_name_key" ON "BusinessUnit"("organizationId", "name");

-- CreateIndex
CREATE INDEX "Person_organizationId_isActive_idx" ON "Person"("organizationId", "isActive");

-- CreateIndex
CREATE INDEX "Person_organizationId_businessUnitId_idx" ON "Person"("organizationId", "businessUnitId");

-- CreateIndex
CREATE INDEX "Person_organizationId_name_idx" ON "Person"("organizationId", "name");

-- CreateIndex
CREATE UNIQUE INDEX "Person_organizationId_email_key" ON "Person"("organizationId", "email");

-- CreateIndex
CREATE INDEX "BusinessUnitFramework_organizationId_frameworkId_idx" ON "BusinessUnitFramework"("organizationId", "frameworkId");

-- CreateIndex
CREATE INDEX "BusinessUnitFramework_organizationId_businessUnitId_idx" ON "BusinessUnitFramework"("organizationId", "businessUnitId");

-- CreateIndex
CREATE UNIQUE INDEX "BusinessUnitFramework_businessUnitId_frameworkId_key" ON "BusinessUnitFramework"("businessUnitId", "frameworkId");

-- CreateIndex
CREATE UNIQUE INDEX "PasswordResetToken_token_key" ON "PasswordResetToken"("token");

-- CreateIndex
CREATE INDEX "PasswordResetToken_expires_idx" ON "PasswordResetToken"("expires");

-- CreateIndex
CREATE INDEX "PasswordResetToken_token_idx" ON "PasswordResetToken"("token");

-- CreateIndex
CREATE INDEX "PasswordResetToken_userId_idx" ON "PasswordResetToken"("userId");

-- CreateIndex
CREATE INDEX "Risk_organizationId_idx" ON "Risk"("organizationId");

-- CreateIndex
CREATE INDEX "Risk_organizationId_severity_idx" ON "Risk"("organizationId", "severity");

-- CreateIndex
CREATE INDEX "Risk_organizationId_status_idx" ON "Risk"("organizationId", "status");

-- CreateIndex
CREATE INDEX "Risk_severity_idx" ON "Risk"("severity");

-- CreateIndex
CREATE INDEX "Risk_status_idx" ON "Risk"("status");

-- CreateIndex
CREATE INDEX "Risk_itOwnerId_idx" ON "Risk"("itOwnerId");

-- CreateIndex
CREATE INDEX "Risk_businessOwnerId_idx" ON "Risk"("businessOwnerId");

-- CreateIndex
CREATE INDEX "Risk_assignedById_idx" ON "Risk"("assignedById");

-- CreateIndex
CREATE INDEX "Risk_impactScore_idx" ON "Risk"("impactScore");

-- CreateIndex
CREATE INDEX "Risk_organizationId_impactScore_idx" ON "Risk"("organizationId", "impactScore");

-- CreateIndex
CREATE INDEX "Risk_initialAccessVectorId_idx" ON "Risk"("initialAccessVectorId");

-- CreateIndex
CREATE INDEX "Risk_businessUnitId_idx" ON "Risk"("businessUnitId");

-- CreateIndex
CREATE INDEX "Risk_assessmentTaskId_idx" ON "Risk"("assessmentTaskId");

-- CreateIndex
CREATE INDEX "Risk_inherentScore_idx" ON "Risk"("inherentScore");

-- CreateIndex
CREATE INDEX "Risk_residualScore_idx" ON "Risk"("residualScore");

-- CreateIndex
CREATE INDEX "Risk_assessmentId_idx" ON "Risk"("assessmentId");

-- CreateIndex
CREATE INDEX "Risk_sourceRiskAssessmentQuestionId_idx" ON "Risk"("sourceRiskAssessmentQuestionId");

-- CreateIndex
CREATE INDEX "Risk_organizationId_enterpriseRiskId_idx" ON "Risk"("organizationId", "enterpriseRiskId");

-- CreateIndex
CREATE INDEX "Risk_assessorId_idx" ON "Risk"("assessorId");

-- CreateIndex
CREATE INDEX "Risk_organizationId_assessorId_status_idx" ON "Risk"("organizationId", "assessorId", "status");

-- CreateIndex
CREATE INDEX "Risk_organizationId_status_assessmentSubmittedAt_idx" ON "Risk"("organizationId", "status", "assessmentSubmittedAt");

-- CreateIndex
CREATE INDEX "Risk_discoveryProjectId_idx" ON "Risk"("discoveryProjectId");

-- CreateIndex
CREATE INDEX "Risk_discoveryStatus_idx" ON "Risk"("discoveryStatus");

-- CreateIndex
CREATE INDEX "Risk_organizationId_discoveryStatus_idx" ON "Risk"("organizationId", "discoveryStatus");

-- CreateIndex
CREATE INDEX "Risk_vendorId_idx" ON "Risk"("vendorId");

-- CreateIndex
CREATE INDEX "Risk_vendorAssessmentId_idx" ON "Risk"("vendorAssessmentId");

-- CreateIndex
CREATE INDEX "Risk_organizationId_vendorId_idx" ON "Risk"("organizationId", "vendorId");

-- CreateIndex
CREATE UNIQUE INDEX "Risk_organizationId_identifier_key" ON "Risk"("organizationId", "identifier");

-- CreateIndex
CREATE INDEX "RiskEvidence_riskId_idx" ON "RiskEvidence"("riskId");

-- CreateIndex
CREATE INDEX "RiskEvidence_evidenceId_idx" ON "RiskEvidence"("evidenceId");

-- CreateIndex
CREATE UNIQUE INDEX "RiskEvidence_riskId_evidenceId_key" ON "RiskEvidence"("riskId", "evidenceId");

-- CreateIndex
CREATE INDEX "RiskStatusHistory_riskId_changedAt_idx" ON "RiskStatusHistory"("riskId", "changedAt");

-- CreateIndex
CREATE INDEX "RiskStatusHistory_organizationId_idx" ON "RiskStatusHistory"("organizationId");

-- CreateIndex
CREATE INDEX "RiskComment_riskId_createdAt_idx" ON "RiskComment"("riskId", "createdAt");

-- CreateIndex
CREATE INDEX "RiskComment_organizationId_idx" ON "RiskComment"("organizationId");

-- CreateIndex
CREATE INDEX "RiskAssessmentProjectComment_projectId_createdAt_idx" ON "RiskAssessmentProjectComment"("projectId", "createdAt");

-- CreateIndex
CREATE INDEX "RiskAssessmentProjectComment_organizationId_idx" ON "RiskAssessmentProjectComment"("organizationId");

-- CreateIndex
CREATE INDEX "RemediationOption_riskId_idx" ON "RemediationOption"("riskId");

-- CreateIndex
CREATE INDEX "RemediationOption_findingId_idx" ON "RemediationOption"("findingId");

-- CreateIndex
CREATE INDEX "RemediationOption_organizationId_riskId_idx" ON "RemediationOption"("organizationId", "riskId");

-- CreateIndex
CREATE INDEX "RemediationOption_organizationId_idx" ON "RemediationOption"("organizationId");

-- CreateIndex
CREATE INDEX "RemediationOption_ownerId_idx" ON "RemediationOption"("ownerId");

-- CreateIndex
CREATE INDEX "EnterpriseRisk_organizationId_idx" ON "EnterpriseRisk"("organizationId");

-- CreateIndex
CREATE INDEX "EnterpriseRisk_organizationId_nextReviewDue_idx" ON "EnterpriseRisk"("organizationId", "nextReviewDue");

-- CreateIndex
CREATE INDEX "EnterpriseRisk_ownerId_idx" ON "EnterpriseRisk"("ownerId");

-- CreateIndex
CREATE UNIQUE INDEX "EnterpriseRisk_organizationId_name_key" ON "EnterpriseRisk"("organizationId", "name");

-- CreateIndex
CREATE INDEX "EnterpriseRiskSeveritySnapshot_enterpriseRiskId_capturedAt_idx" ON "EnterpriseRiskSeveritySnapshot"("enterpriseRiskId", "capturedAt");

-- CreateIndex
CREATE INDEX "EnterpriseRiskReview_enterpriseRiskId_reviewedAt_idx" ON "EnterpriseRiskReview"("enterpriseRiskId", "reviewedAt");

-- CreateIndex
CREATE INDEX "EnterpriseRiskReview_reviewerId_idx" ON "EnterpriseRiskReview"("reviewerId");

-- CreateIndex
CREATE UNIQUE INDEX "Session_sessionToken_key" ON "Session"("sessionToken");

-- CreateIndex
CREATE INDEX "Session_userId_idx" ON "Session"("userId");

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE INDEX "User_email_idx" ON "User"("email");

-- CreateIndex
CREATE INDEX "User_organizationId_idx" ON "User"("organizationId");

-- CreateIndex
CREATE INDEX "User_organizationId_businessUnitId_idx" ON "User"("organizationId", "businessUnitId");

-- CreateIndex
CREATE UNIQUE INDEX "VerificationToken_token_key" ON "VerificationToken"("token");

-- CreateIndex
CREATE UNIQUE INDEX "VerificationToken_identifier_token_key" ON "VerificationToken"("identifier", "token");

-- CreateIndex
CREATE INDEX "RiskTemplate_organizationId_category_idx" ON "RiskTemplate"("organizationId", "category");

-- CreateIndex
CREATE INDEX "RiskTemplate_organizationId_idx" ON "RiskTemplate"("organizationId");

-- CreateIndex
CREATE INDEX "EvidenceRequest_organizationId_recipientUserId_status_idx" ON "EvidenceRequest"("organizationId", "recipientUserId", "status");

-- CreateIndex
CREATE INDEX "EvidenceRequest_organizationId_requestedById_idx" ON "EvidenceRequest"("organizationId", "requestedById");

-- CreateIndex
CREATE INDEX "EvidenceRequest_dueDate_status_idx" ON "EvidenceRequest"("dueDate", "status");

-- CreateIndex
CREATE INDEX "EvidenceRequest_organizationId_idx" ON "EvidenceRequest"("organizationId");

-- CreateIndex
CREATE INDEX "FrameworkCoverage_organizationId_idx" ON "FrameworkCoverage"("organizationId");

-- CreateIndex
CREATE INDEX "FrameworkCoverage_organizationId_businessUnitId_idx" ON "FrameworkCoverage"("organizationId", "businessUnitId");

-- CreateIndex
CREATE UNIQUE INDEX "FrameworkCoverage_frameworkId_organizationId_businessUnitId_key" ON "FrameworkCoverage"("frameworkId", "organizationId", "businessUnitId");

-- CreateIndex
CREATE INDEX "CoverageHistory_organizationId_snapshotDate_idx" ON "CoverageHistory"("organizationId", "snapshotDate");

-- CreateIndex
CREATE INDEX "CoverageHistory_frameworkId_snapshotDate_idx" ON "CoverageHistory"("frameworkId", "snapshotDate");

-- CreateIndex
CREATE INDEX "CoverageHistory_organizationId_businessUnitId_snapshotDate_idx" ON "CoverageHistory"("organizationId", "businessUnitId", "snapshotDate");

-- CreateIndex
CREATE UNIQUE INDEX "CoverageHistory_frameworkId_organizationId_businessUnitId_s_key" ON "CoverageHistory"("frameworkId", "organizationId", "businessUnitId", "snapshotDate");

-- CreateIndex
CREATE INDEX "IdentifierSequence_organizationId_idx" ON "IdentifierSequence"("organizationId");

-- CreateIndex
CREATE UNIQUE INDEX "IdentifierSequence_organizationId_prefix_year_key" ON "IdentifierSequence"("organizationId", "prefix", "year");

-- CreateIndex
CREATE UNIQUE INDEX "Finding_questionnaireResponseId_key" ON "Finding"("questionnaireResponseId");

-- CreateIndex
CREATE INDEX "Finding_organizationId_id_idx" ON "Finding"("organizationId", "id");

-- CreateIndex
CREATE INDEX "Finding_organizationId_status_idx" ON "Finding"("organizationId", "status");

-- CreateIndex
CREATE INDEX "Finding_organizationId_createdAt_idx" ON "Finding"("organizationId", "createdAt");

-- CreateIndex
CREATE INDEX "Finding_organizationId_source_idx" ON "Finding"("organizationId", "source");

-- CreateIndex
CREATE INDEX "Finding_organizationId_assigneeId_idx" ON "Finding"("organizationId", "assigneeId");

-- CreateIndex
CREATE INDEX "Finding_organizationId_dueDate_idx" ON "Finding"("organizationId", "dueDate");

-- CreateIndex
CREATE INDEX "Finding_slaBreached_status_idx" ON "Finding"("slaBreached", "status");

-- CreateIndex
CREATE INDEX "Finding_vendorId_idx" ON "Finding"("vendorId");

-- CreateIndex
CREATE INDEX "Finding_vendorAssessmentId_idx" ON "Finding"("vendorAssessmentId");

-- CreateIndex
CREATE INDEX "Finding_organizationId_vendorId_idx" ON "Finding"("organizationId", "vendorId");

-- CreateIndex
CREATE INDEX "Finding_sourceMaturityAssessmentId_idx" ON "Finding"("sourceMaturityAssessmentId");

-- CreateIndex
CREATE INDEX "Finding_sourceMaturityDomainId_idx" ON "Finding"("sourceMaturityDomainId");

-- CreateIndex
CREATE INDEX "Finding_sourceComplianceAssessmentId_idx" ON "Finding"("sourceComplianceAssessmentId");

-- CreateIndex
CREATE INDEX "Finding_sourceRiskAssessmentQuestionId_idx" ON "Finding"("sourceRiskAssessmentQuestionId");

-- CreateIndex
CREATE INDEX "Finding_discoveryProjectId_idx" ON "Finding"("discoveryProjectId");

-- CreateIndex
CREATE INDEX "Finding_enterpriseRiskId_idx" ON "Finding"("enterpriseRiskId");

-- CreateIndex
CREATE UNIQUE INDEX "Finding_organizationId_identifier_key" ON "Finding"("organizationId", "identifier");

-- CreateIndex
CREATE UNIQUE INDEX "RiskAssessment_findingId_key" ON "RiskAssessment"("findingId");

-- CreateIndex
CREATE INDEX "RiskAssessment_organizationId_id_idx" ON "RiskAssessment"("organizationId", "id");

-- CreateIndex
CREATE INDEX "RiskAssessment_organizationId_status_idx" ON "RiskAssessment"("organizationId", "status");

-- CreateIndex
CREATE INDEX "RiskAssessment_organizationId_findingId_idx" ON "RiskAssessment"("organizationId", "findingId");

-- CreateIndex
CREATE INDEX "RiskAssessment_organizationId_createdAt_idx" ON "RiskAssessment"("organizationId", "createdAt");

-- CreateIndex
CREATE INDEX "RiskAssessment_riskOwnerId_idx" ON "RiskAssessment"("riskOwnerId");

-- CreateIndex
CREATE UNIQUE INDEX "RiskAssessment_organizationId_identifier_key" ON "RiskAssessment"("organizationId", "identifier");

-- CreateIndex
CREATE INDEX "RiskScenario_organizationId_assessmentId_idx" ON "RiskScenario"("organizationId", "assessmentId");

-- CreateIndex
CREATE UNIQUE INDEX "RiskRegisterEntry_assessmentId_key" ON "RiskRegisterEntry"("assessmentId");

-- CreateIndex
CREATE UNIQUE INDEX "RiskRegisterEntry_riskId_key" ON "RiskRegisterEntry"("riskId");

-- CreateIndex
CREATE INDEX "RiskRegisterEntry_organizationId_id_idx" ON "RiskRegisterEntry"("organizationId", "id");

-- CreateIndex
CREATE INDEX "RiskRegisterEntry_organizationId_status_idx" ON "RiskRegisterEntry"("organizationId", "status");

-- CreateIndex
CREATE INDEX "RiskRegisterEntry_organizationId_ownerId_idx" ON "RiskRegisterEntry"("organizationId", "ownerId");

-- CreateIndex
CREATE INDEX "RiskRegisterEntry_organizationId_slaDueDate_idx" ON "RiskRegisterEntry"("organizationId", "slaDueDate");

-- CreateIndex
CREATE UNIQUE INDEX "RiskRegisterEntry_organizationId_identifier_key" ON "RiskRegisterEntry"("organizationId", "identifier");

-- CreateIndex
CREATE INDEX "RiskRegisterStatusHistory_entryId_changedAt_idx" ON "RiskRegisterStatusHistory"("entryId", "changedAt");

-- CreateIndex
CREATE INDEX "RiskRegisterStatusHistory_organizationId_idx" ON "RiskRegisterStatusHistory"("organizationId");

-- CreateIndex
CREATE INDEX "RiskControlLink_organizationId_riskId_idx" ON "RiskControlLink"("organizationId", "riskId");

-- CreateIndex
CREATE INDEX "RiskControlLink_organizationId_controlId_idx" ON "RiskControlLink"("organizationId", "controlId");

-- CreateIndex
CREATE INDEX "RiskControlLink_controlId_linkType_idx" ON "RiskControlLink"("controlId", "linkType");

-- CreateIndex
CREATE UNIQUE INDEX "RiskControlLink_riskId_controlId_key" ON "RiskControlLink"("riskId", "controlId");

-- CreateIndex
CREATE INDEX "FindingControlLink_organizationId_findingId_idx" ON "FindingControlLink"("organizationId", "findingId");

-- CreateIndex
CREATE INDEX "FindingControlLink_organizationId_controlId_idx" ON "FindingControlLink"("organizationId", "controlId");

-- CreateIndex
CREATE INDEX "FindingControlLink_controlId_linkType_idx" ON "FindingControlLink"("controlId", "linkType");

-- CreateIndex
CREATE UNIQUE INDEX "FindingControlLink_findingId_controlId_key" ON "FindingControlLink"("findingId", "controlId");

-- CreateIndex
CREATE INDEX "FindingComment_organizationId_findingId_idx" ON "FindingComment"("organizationId", "findingId");

-- CreateIndex
CREATE INDEX "FindingComment_findingId_createdAt_idx" ON "FindingComment"("findingId", "createdAt");

-- CreateIndex
CREATE INDEX "FindingEvidence_organizationId_findingId_idx" ON "FindingEvidence"("organizationId", "findingId");

-- CreateIndex
CREATE INDEX "FindingEvidence_evidenceId_idx" ON "FindingEvidence"("evidenceId");

-- CreateIndex
CREATE UNIQUE INDEX "FindingEvidence_findingId_evidenceId_key" ON "FindingEvidence"("findingId", "evidenceId");

-- CreateIndex
CREATE UNIQUE INDEX "RiskAssessmentQuestionnaire_riskAssessmentProjectId_key" ON "RiskAssessmentQuestionnaire"("riskAssessmentProjectId");

-- CreateIndex
CREATE INDEX "RiskAssessmentQuestionnaire_organizationId_idx" ON "RiskAssessmentQuestionnaire"("organizationId");

-- CreateIndex
CREATE INDEX "RiskAssessmentQuestionnaire_riskAssessmentProjectId_idx" ON "RiskAssessmentQuestionnaire"("riskAssessmentProjectId");

-- CreateIndex
CREATE INDEX "RiskAssessmentQuestionnaire_templateId_idx" ON "RiskAssessmentQuestionnaire"("templateId");

-- CreateIndex
CREATE INDEX "RiskAssessmentSection_questionnaireId_idx" ON "RiskAssessmentSection"("questionnaireId");

-- CreateIndex
CREATE INDEX "RiskAssessmentSection_questionnaireId_order_idx" ON "RiskAssessmentSection"("questionnaireId", "order");

-- CreateIndex
CREATE INDEX "RiskAssessmentQuestion_sectionId_idx" ON "RiskAssessmentQuestion"("sectionId");

-- CreateIndex
CREATE INDEX "RiskAssessmentQuestion_sectionId_order_idx" ON "RiskAssessmentQuestion"("sectionId", "order");

-- CreateIndex
CREATE INDEX "RiskAssessmentQuestion_templateQuestionId_idx" ON "RiskAssessmentQuestion"("templateQuestionId");

-- CreateIndex
CREATE INDEX "RiskAssessmentQuestion_standardControlId_idx" ON "RiskAssessmentQuestion"("standardControlId");

-- CreateIndex
CREATE INDEX "RiskAssessmentQuestion_organizationalControlId_idx" ON "RiskAssessmentQuestion"("organizationalControlId");

-- CreateIndex
CREATE INDEX "RiskAssessmentQuestionEvidence_organizationId_questionId_idx" ON "RiskAssessmentQuestionEvidence"("organizationId", "questionId");

-- CreateIndex
CREATE INDEX "RiskAssessmentQuestionEvidence_evidenceId_idx" ON "RiskAssessmentQuestionEvidence"("evidenceId");

-- CreateIndex
CREATE UNIQUE INDEX "RiskAssessmentQuestionEvidence_questionId_evidenceId_key" ON "RiskAssessmentQuestionEvidence"("questionId", "evidenceId");

-- CreateIndex
CREATE INDEX "RiskThreatStep_riskId_stepOrder_idx" ON "RiskThreatStep"("riskId", "stepOrder");

-- CreateIndex
CREATE INDEX "RiskThreatStep_techniqueId_idx" ON "RiskThreatStep"("techniqueId");

-- CreateIndex
CREATE UNIQUE INDEX "RiskThreatStep_riskId_techniqueId_key" ON "RiskThreatStep"("riskId", "techniqueId");

-- CreateIndex
CREATE INDEX "FindingThreatStep_findingId_stepOrder_idx" ON "FindingThreatStep"("findingId", "stepOrder");

-- CreateIndex
CREATE INDEX "FindingThreatStep_techniqueId_idx" ON "FindingThreatStep"("techniqueId");

-- CreateIndex
CREATE UNIQUE INDEX "FindingThreatStep_findingId_techniqueId_key" ON "FindingThreatStep"("findingId", "techniqueId");

-- CreateIndex
CREATE INDEX "FindingThreatObjective_findingId_idx" ON "FindingThreatObjective"("findingId");

-- CreateIndex
CREATE INDEX "FindingThreatObjective_techniqueId_idx" ON "FindingThreatObjective"("techniqueId");

-- CreateIndex
CREATE UNIQUE INDEX "FindingThreatObjective_findingId_techniqueId_key" ON "FindingThreatObjective"("findingId", "techniqueId");

-- CreateIndex
CREATE INDEX "RiskThreatObjective_riskId_idx" ON "RiskThreatObjective"("riskId");

-- CreateIndex
CREATE INDEX "RiskThreatObjective_techniqueId_idx" ON "RiskThreatObjective"("techniqueId");

-- CreateIndex
CREATE UNIQUE INDEX "RiskThreatObjective_riskId_techniqueId_key" ON "RiskThreatObjective"("riskId", "techniqueId");

-- CreateIndex
CREATE INDEX "RiskTreatment_organizationId_riskId_idx" ON "RiskTreatment"("organizationId", "riskId");

-- CreateIndex
CREATE INDEX "RiskTreatment_riskId_idx" ON "RiskTreatment"("riskId");

-- CreateIndex
CREATE INDEX "RiskTreatment_organizationId_dueDate_idx" ON "RiskTreatment"("organizationId", "dueDate");

-- CreateIndex
CREATE INDEX "RiskTreatment_slaBreached_dueDate_idx" ON "RiskTreatment"("slaBreached", "dueDate");

-- CreateIndex
CREATE INDEX "RiskTreatment_assignedToId_idx" ON "RiskTreatment"("assignedToId");

-- CreateIndex
CREATE INDEX "RiskTreatment_treatmentBusinessUnitId_idx" ON "RiskTreatment"("treatmentBusinessUnitId");

-- CreateIndex
CREATE INDEX "RiskTreatment_actionStatus_targetCompletionDate_idx" ON "RiskTreatment"("actionStatus", "targetCompletionDate");

-- CreateIndex
CREATE INDEX "EmailQueue_status_createdAt_idx" ON "EmailQueue"("status", "createdAt");

-- CreateIndex
CREATE INDEX "EmailQueue_organizationId_status_idx" ON "EmailQueue"("organizationId", "status");

-- CreateIndex
CREATE INDEX "EmailQueue_relatedEntityId_idx" ON "EmailQueue"("relatedEntityId");

-- CreateIndex
CREATE INDEX "EmailQueue_status_lastRetryAt_idx" ON "EmailQueue"("status", "lastRetryAt");

-- CreateIndex
CREATE UNIQUE INDEX "MitreTactic_externalId_key" ON "MitreTactic"("externalId");

-- CreateIndex
CREATE INDEX "MitreTactic_killChainOrder_idx" ON "MitreTactic"("killChainOrder");

-- CreateIndex
CREATE INDEX "MitreTactic_shortName_idx" ON "MitreTactic"("shortName");

-- CreateIndex
CREATE UNIQUE INDEX "MitreTechnique_externalId_key" ON "MitreTechnique"("externalId");

-- CreateIndex
CREATE INDEX "MitreTechnique_isSubTechnique_idx" ON "MitreTechnique"("isSubTechnique");

-- CreateIndex
CREATE INDEX "MitreTechnique_parentId_idx" ON "MitreTechnique"("parentId");

-- CreateIndex
CREATE INDEX "MitreTechnique_name_idx" ON "MitreTechnique"("name");

-- CreateIndex
CREATE INDEX "MitreTacticTechnique_tacticId_idx" ON "MitreTacticTechnique"("tacticId");

-- CreateIndex
CREATE INDEX "MitreTacticTechnique_techniqueId_idx" ON "MitreTacticTechnique"("techniqueId");

-- CreateIndex
CREATE UNIQUE INDEX "MitreTacticTechnique_tacticId_techniqueId_key" ON "MitreTacticTechnique"("tacticId", "techniqueId");

-- CreateIndex
CREATE INDEX "OrganizationalControl_organizationId_idx" ON "OrganizationalControl"("organizationId");

-- CreateIndex
CREATE INDEX "OrganizationalControl_organizationId_status_idx" ON "OrganizationalControl"("organizationId", "status");

-- CreateIndex
CREATE INDEX "OrganizationalControl_organizationId_nextTestDueDate_idx" ON "OrganizationalControl"("organizationId", "nextTestDueDate");

-- CreateIndex
CREATE INDEX "OrganizationalControl_organizationId_retirementDate_idx" ON "OrganizationalControl"("organizationId", "retirementDate");

-- CreateIndex
CREATE UNIQUE INDEX "OrganizationalControl_organizationId_name_key" ON "OrganizationalControl"("organizationId", "name");

-- CreateIndex
CREATE UNIQUE INDEX "OrganizationalControl_organizationId_localControlId_key" ON "OrganizationalControl"("organizationId", "localControlId");

-- CreateIndex
CREATE INDEX "OrgControlFrameworkMapping_organizationId_orgControlId_idx" ON "OrgControlFrameworkMapping"("organizationId", "orgControlId");

-- CreateIndex
CREATE INDEX "OrgControlFrameworkMapping_organizationId_frameworkControlI_idx" ON "OrgControlFrameworkMapping"("organizationId", "frameworkControlId");

-- CreateIndex
CREATE INDEX "OrgControlFrameworkMapping_organizationId_status_idx" ON "OrgControlFrameworkMapping"("organizationId", "status");

-- CreateIndex
CREATE UNIQUE INDEX "OrgControlFrameworkMapping_orgControlId_frameworkControlId_key" ON "OrgControlFrameworkMapping"("orgControlId", "frameworkControlId");

-- CreateIndex
CREATE INDEX "OrgControlAssignment_organizationId_orgControlId_idx" ON "OrgControlAssignment"("organizationId", "orgControlId");

-- CreateIndex
CREATE INDEX "OrgControlAssignment_personId_idx" ON "OrgControlAssignment"("personId");

-- CreateIndex
CREATE UNIQUE INDEX "OrgControlAssignment_orgControlId_personId_role_key" ON "OrgControlAssignment"("orgControlId", "personId", "role");

-- CreateIndex
CREATE INDEX "OrgControlEvidenceRequirement_organizationId_orgControlId_idx" ON "OrgControlEvidenceRequirement"("organizationId", "orgControlId");

-- CreateIndex
CREATE INDEX "OrgControlEvidence_organizationId_orgControlId_idx" ON "OrgControlEvidence"("organizationId", "orgControlId");

-- CreateIndex
CREATE INDEX "OrgControlEvidence_evidenceId_idx" ON "OrgControlEvidence"("evidenceId");

-- CreateIndex
CREATE UNIQUE INDEX "OrgControlEvidence_orgControlId_evidenceId_key" ON "OrgControlEvidence"("orgControlId", "evidenceId");

-- CreateIndex
CREATE INDEX "OrgControlTestRecord_organizationId_orgControlId_idx" ON "OrgControlTestRecord"("organizationId", "orgControlId");

-- CreateIndex
CREATE INDEX "OrgControlTestRecord_orgControlId_testedAt_idx" ON "OrgControlTestRecord"("orgControlId", "testedAt");

-- CreateIndex
CREATE INDEX "OrgControlDeficiency_organizationId_remediationStatus_idx" ON "OrgControlDeficiency"("organizationId", "remediationStatus");

-- CreateIndex
CREATE INDEX "OrgControlDeficiency_orgControlId_idx" ON "OrgControlDeficiency"("orgControlId");

-- CreateIndex
CREATE INDEX "OrgControlDeficiency_remediationOwnerId_idx" ON "OrgControlDeficiency"("remediationOwnerId");

-- CreateIndex
CREATE INDEX "OrgControlException_organizationId_status_idx" ON "OrgControlException"("organizationId", "status");

-- CreateIndex
CREATE INDEX "OrgControlException_orgControlId_idx" ON "OrgControlException"("orgControlId");

-- CreateIndex
CREATE INDEX "OrgControlException_expiresAt_idx" ON "OrgControlException"("expiresAt");

-- CreateIndex
CREATE INDEX "OrgControlException_status_expiresAt_idx" ON "OrgControlException"("status", "expiresAt");

-- CreateIndex
CREATE INDEX "OrgControlDependency_organizationId_parentOrgControlId_idx" ON "OrgControlDependency"("organizationId", "parentOrgControlId");

-- CreateIndex
CREATE INDEX "OrgControlDependency_childOrgControlId_idx" ON "OrgControlDependency"("childOrgControlId");

-- CreateIndex
CREATE INDEX "RiskOrganizationalControl_organizationId_idx" ON "RiskOrganizationalControl"("organizationId");

-- CreateIndex
CREATE INDEX "RiskOrganizationalControl_riskId_idx" ON "RiskOrganizationalControl"("riskId");

-- CreateIndex
CREATE INDEX "RiskOrganizationalControl_organizationalControlId_idx" ON "RiskOrganizationalControl"("organizationalControlId");

-- CreateIndex
CREATE UNIQUE INDEX "RiskOrganizationalControl_riskId_organizationalControlId_key" ON "RiskOrganizationalControl"("riskId", "organizationalControlId");

-- CreateIndex
CREATE INDEX "FindingOrganizationalControl_organizationId_idx" ON "FindingOrganizationalControl"("organizationId");

-- CreateIndex
CREATE INDEX "FindingOrganizationalControl_findingId_idx" ON "FindingOrganizationalControl"("findingId");

-- CreateIndex
CREATE INDEX "FindingOrganizationalControl_organizationalControlId_idx" ON "FindingOrganizationalControl"("organizationalControlId");

-- CreateIndex
CREATE UNIQUE INDEX "FindingOrganizationalControl_findingId_organizationalContro_key" ON "FindingOrganizationalControl"("findingId", "organizationalControlId");

-- CreateIndex
CREATE INDEX "Standard_organizationId_idx" ON "Standard"("organizationId");

-- CreateIndex
CREATE INDEX "Standard_organizationId_status_idx" ON "Standard"("organizationId", "status");

-- CreateIndex
CREATE INDEX "Standard_ownerId_idx" ON "Standard"("ownerId");

-- CreateIndex
CREATE UNIQUE INDEX "Standard_organizationId_title_key" ON "Standard"("organizationId", "title");

-- CreateIndex
CREATE INDEX "StandardControl_standardId_idx" ON "StandardControl"("standardId");

-- CreateIndex
CREATE INDEX "StandardControl_standardId_sortOrder_idx" ON "StandardControl"("standardId", "sortOrder");

-- CreateIndex
CREATE UNIQUE INDEX "StandardControl_standardId_code_key" ON "StandardControl"("standardId", "code");

-- CreateIndex
CREATE INDEX "StandardControlMapping_standardControlId_idx" ON "StandardControlMapping"("standardControlId");

-- CreateIndex
CREATE INDEX "StandardControlMapping_controlId_idx" ON "StandardControlMapping"("controlId");

-- CreateIndex
CREATE UNIQUE INDEX "StandardControlMapping_standardControlId_controlId_key" ON "StandardControlMapping"("standardControlId", "controlId");

-- CreateIndex
CREATE INDEX "FrameworkControlMapping_organizationId_idx" ON "FrameworkControlMapping"("organizationId");

-- CreateIndex
CREATE INDEX "FrameworkControlMapping_organizationId_sourceControlId_idx" ON "FrameworkControlMapping"("organizationId", "sourceControlId");

-- CreateIndex
CREATE INDEX "FrameworkControlMapping_organizationId_targetControlId_idx" ON "FrameworkControlMapping"("organizationId", "targetControlId");

-- CreateIndex
CREATE UNIQUE INDEX "FrameworkControlMapping_sourceControlId_targetControlId_key" ON "FrameworkControlMapping"("sourceControlId", "targetControlId");

-- CreateIndex
CREATE INDEX "ControlException_organizationId_idx" ON "ControlException"("organizationId");

-- CreateIndex
CREATE INDEX "ControlException_organizationId_status_idx" ON "ControlException"("organizationId", "status");

-- CreateIndex
CREATE INDEX "ControlException_standardControlId_idx" ON "ControlException"("standardControlId");

-- CreateIndex
CREATE INDEX "ControlException_requestedById_idx" ON "ControlException"("requestedById");

-- CreateIndex
CREATE INDEX "ControlException_expiresAt_idx" ON "ControlException"("expiresAt");

-- CreateIndex
CREATE INDEX "ControlException_status_expiresAt_idx" ON "ControlException"("status", "expiresAt");

-- CreateIndex
CREATE INDEX "MaturityFramework_organizationId_isActive_idx" ON "MaturityFramework"("organizationId", "isActive");

-- CreateIndex
CREATE INDEX "MaturityFramework_type_idx" ON "MaturityFramework"("type");

-- CreateIndex
CREATE UNIQUE INDEX "MaturityFramework_organizationId_type_version_key" ON "MaturityFramework"("organizationId", "type", "version");

-- CreateIndex
CREATE INDEX "MaturityDomain_frameworkId_level_idx" ON "MaturityDomain"("frameworkId", "level");

-- CreateIndex
CREATE INDEX "MaturityDomain_parentId_idx" ON "MaturityDomain"("parentId");

-- CreateIndex
CREATE UNIQUE INDEX "MaturityDomain_frameworkId_code_key" ON "MaturityDomain"("frameworkId", "code");

-- CreateIndex
CREATE INDEX "MaturityAssessment_organizationId_status_idx" ON "MaturityAssessment"("organizationId", "status");

-- CreateIndex
CREATE INDEX "MaturityAssessment_organizationId_frameworkId_idx" ON "MaturityAssessment"("organizationId", "frameworkId");

-- CreateIndex
CREATE INDEX "MaturityAssessment_organizationId_businessUnitId_idx" ON "MaturityAssessment"("organizationId", "businessUnitId");

-- CreateIndex
CREATE UNIQUE INDEX "MaturityAssessment_organizationId_identifier_key" ON "MaturityAssessment"("organizationId", "identifier");

-- CreateIndex
CREATE INDEX "MaturityDomainScore_assessmentId_idx" ON "MaturityDomainScore"("assessmentId");

-- CreateIndex
CREATE UNIQUE INDEX "MaturityDomainScore_assessmentId_domainId_key" ON "MaturityDomainScore"("assessmentId", "domainId");

-- CreateIndex
CREATE INDEX "AssessorAssignment_assessmentId_idx" ON "AssessorAssignment"("assessmentId");

-- CreateIndex
CREATE INDEX "AssessorAssignment_userId_status_idx" ON "AssessorAssignment"("userId", "status");

-- CreateIndex
CREATE UNIQUE INDEX "AssessorAssignment_assessmentId_userId_key" ON "AssessorAssignment"("assessmentId", "userId");

-- CreateIndex
CREATE INDEX "MaturitySnapshot_assessmentId_snapshotDate_idx" ON "MaturitySnapshot"("assessmentId", "snapshotDate");

-- CreateIndex
CREATE UNIQUE INDEX "MaturitySnapshot_assessmentId_snapshotDate_key" ON "MaturitySnapshot"("assessmentId", "snapshotDate");

-- CreateIndex
CREATE INDEX "MaturityQuestion_frameworkId_domainId_idx" ON "MaturityQuestion"("frameworkId", "domainId");

-- CreateIndex
CREATE INDEX "MaturityQuestion_organizationId_isActive_idx" ON "MaturityQuestion"("organizationId", "isActive");

-- CreateIndex
CREATE INDEX "MaturityQuestion_frameworkId_practiceLevel_idx" ON "MaturityQuestion"("frameworkId", "practiceLevel");

-- CreateIndex
CREATE UNIQUE INDEX "MaturityQuestion_frameworkId_practiceCode_key" ON "MaturityQuestion"("frameworkId", "practiceCode");

-- CreateIndex
CREATE INDEX "MaturityQuestionResponse_assessmentId_idx" ON "MaturityQuestionResponse"("assessmentId");

-- CreateIndex
CREATE UNIQUE INDEX "MaturityQuestionResponse_assessmentId_questionId_key" ON "MaturityQuestionResponse"("assessmentId", "questionId");

-- CreateIndex
CREATE INDEX "ComplianceAssessment_organizationId_status_idx" ON "ComplianceAssessment"("organizationId", "status");

-- CreateIndex
CREATE INDEX "ComplianceAssessment_organizationId_frameworkId_idx" ON "ComplianceAssessment"("organizationId", "frameworkId");

-- CreateIndex
CREATE INDEX "ComplianceAssessment_organizationId_businessUnitId_idx" ON "ComplianceAssessment"("organizationId", "businessUnitId");

-- CreateIndex
CREATE INDEX "ComplianceAssessment_ownerId_idx" ON "ComplianceAssessment"("ownerId");

-- CreateIndex
CREATE INDEX "ComplianceAssessment_assessorId_idx" ON "ComplianceAssessment"("assessorId");

-- CreateIndex
CREATE UNIQUE INDEX "ComplianceAssessment_organizationId_identifier_key" ON "ComplianceAssessment"("organizationId", "identifier");

-- CreateIndex
CREATE INDEX "ControlAssessmentScore_assessmentId_idx" ON "ControlAssessmentScore"("assessmentId");

-- CreateIndex
CREATE INDEX "ControlAssessmentScore_controlId_idx" ON "ControlAssessmentScore"("controlId");

-- CreateIndex
CREATE INDEX "ControlAssessmentScore_assessmentId_status_idx" ON "ControlAssessmentScore"("assessmentId", "status");

-- CreateIndex
CREATE UNIQUE INDEX "ControlAssessmentScore_assessmentId_controlId_key" ON "ControlAssessmentScore"("assessmentId", "controlId");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_organizationId_idx" ON "RiskAssessmentProject"("organizationId");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_organizationId_status_idx" ON "RiskAssessmentProject"("organizationId", "status");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_organizationId_assigneeId_idx" ON "RiskAssessmentProject"("organizationId", "assigneeId");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_assigneeId_idx" ON "RiskAssessmentProject"("assigneeId");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_status_idx" ON "RiskAssessmentProject"("status");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_reassessmentDueDate_idx" ON "RiskAssessmentProject"("reassessmentDueDate");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_organizationId_reassessmentDueDate_idx" ON "RiskAssessmentProject"("organizationId", "reassessmentDueDate");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_parentAssessmentId_idx" ON "RiskAssessmentProject"("parentAssessmentId");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_createdById_idx" ON "RiskAssessmentProject"("createdById");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_matrixVersionId_idx" ON "RiskAssessmentProject"("matrixVersionId");

-- CreateIndex
CREATE INDEX "RiskAssessmentProject_riskOwnerId_idx" ON "RiskAssessmentProject"("riskOwnerId");

-- CreateIndex
CREATE INDEX "Vendor_organizationId_idx" ON "Vendor"("organizationId");

-- CreateIndex
CREATE INDEX "Vendor_organizationId_status_idx" ON "Vendor"("organizationId", "status");

-- CreateIndex
CREATE INDEX "Vendor_organizationId_riskTier_idx" ON "Vendor"("organizationId", "riskTier");

-- CreateIndex
CREATE INDEX "Vendor_organizationId_nextReviewDate_idx" ON "Vendor"("organizationId", "nextReviewDate");

-- CreateIndex
CREATE INDEX "Vendor_organizationId_businessUnitId_idx" ON "Vendor"("organizationId", "businessUnitId");

-- CreateIndex
CREATE INDEX "Vendor_itOwnerId_idx" ON "Vendor"("itOwnerId");

-- CreateIndex
CREATE INDEX "Vendor_businessOwnerId_idx" ON "Vendor"("businessOwnerId");

-- CreateIndex
CREATE UNIQUE INDEX "Vendor_organizationId_identifier_key" ON "Vendor"("organizationId", "identifier");

-- CreateIndex
CREATE INDEX "VendorAssessment_organizationId_idx" ON "VendorAssessment"("organizationId");

-- CreateIndex
CREATE INDEX "VendorAssessment_organizationId_status_idx" ON "VendorAssessment"("organizationId", "status");

-- CreateIndex
CREATE INDEX "VendorAssessment_organizationId_vendorId_idx" ON "VendorAssessment"("organizationId", "vendorId");

-- CreateIndex
CREATE INDEX "VendorAssessment_vendorId_idx" ON "VendorAssessment"("vendorId");

-- CreateIndex
CREATE INDEX "VendorAssessment_assessorId_idx" ON "VendorAssessment"("assessorId");

-- CreateIndex
CREATE INDEX "VendorAssessment_organizationId_dueDate_idx" ON "VendorAssessment"("organizationId", "dueDate");

-- CreateIndex
CREATE UNIQUE INDEX "VendorAssessment_organizationId_identifier_key" ON "VendorAssessment"("organizationId", "identifier");

-- CreateIndex
CREATE INDEX "VendorAssessmentComment_assessmentId_idx" ON "VendorAssessmentComment"("assessmentId");

-- CreateIndex
CREATE INDEX "VendorAssessmentComment_authorId_idx" ON "VendorAssessmentComment"("authorId");

-- CreateIndex
CREATE INDEX "QuestionnaireTemplate_organizationId_idx" ON "QuestionnaireTemplate"("organizationId");

-- CreateIndex
CREATE INDEX "QuestionnaireTemplate_organizationId_isActive_idx" ON "QuestionnaireTemplate"("organizationId", "isActive");

-- CreateIndex
CREATE INDEX "QuestionnaireTemplate_organizationId_usageType_idx" ON "QuestionnaireTemplate"("organizationId", "usageType");

-- CreateIndex
CREATE INDEX "QuestionnaireTemplate_isSystemTemplate_idx" ON "QuestionnaireTemplate"("isSystemTemplate");

-- CreateIndex
CREATE UNIQUE INDEX "QuestionnaireTemplate_organizationId_name_version_key" ON "QuestionnaireTemplate"("organizationId", "name", "version");

-- CreateIndex
CREATE INDEX "QuestionnaireSection_templateId_idx" ON "QuestionnaireSection"("templateId");

-- CreateIndex
CREATE INDEX "QuestionnaireSection_templateId_sortOrder_idx" ON "QuestionnaireSection"("templateId", "sortOrder");

-- CreateIndex
CREATE INDEX "QuestionnaireQuestion_sectionId_idx" ON "QuestionnaireQuestion"("sectionId");

-- CreateIndex
CREATE INDEX "QuestionnaireQuestion_sectionId_sortOrder_idx" ON "QuestionnaireQuestion"("sectionId", "sortOrder");

-- CreateIndex
CREATE INDEX "QuestionnaireQuestion_standardControlId_idx" ON "QuestionnaireQuestion"("standardControlId");

-- CreateIndex
CREATE INDEX "QuestionnaireQuestion_organizationalControlId_idx" ON "QuestionnaireQuestion"("organizationalControlId");

-- CreateIndex
CREATE INDEX "QuestionChoice_questionId_idx" ON "QuestionChoice"("questionId");

-- CreateIndex
CREATE INDEX "QuestionChoice_questionId_sortOrder_idx" ON "QuestionChoice"("questionId", "sortOrder");

-- CreateIndex
CREATE UNIQUE INDEX "AssessmentQuestionnaire_accessToken_key" ON "AssessmentQuestionnaire"("accessToken");

-- CreateIndex
CREATE INDEX "AssessmentQuestionnaire_assessmentId_idx" ON "AssessmentQuestionnaire"("assessmentId");

-- CreateIndex
CREATE INDEX "AssessmentQuestionnaire_templateId_idx" ON "AssessmentQuestionnaire"("templateId");

-- CreateIndex
CREATE INDEX "AssessmentQuestionnaire_accessToken_idx" ON "AssessmentQuestionnaire"("accessToken");

-- CreateIndex
CREATE INDEX "AssessmentQuestionnaire_status_idx" ON "AssessmentQuestionnaire"("status");

-- CreateIndex
CREATE INDEX "QuestionnaireResponse_questionnaireId_idx" ON "QuestionnaireResponse"("questionnaireId");

-- CreateIndex
CREATE INDEX "QuestionnaireResponse_questionId_idx" ON "QuestionnaireResponse"("questionId");

-- CreateIndex
CREATE UNIQUE INDEX "QuestionnaireResponse_questionnaireId_questionId_key" ON "QuestionnaireResponse"("questionnaireId", "questionId");

-- CreateIndex
CREATE INDEX "QuestionnaireReminder_questionnaireId_idx" ON "QuestionnaireReminder"("questionnaireId");

-- CreateIndex
CREATE INDEX "QuestionnaireReminder_questionnaireId_sentAt_idx" ON "QuestionnaireReminder"("questionnaireId", "sentAt");

-- CreateIndex
CREATE UNIQUE INDEX "QuestionnaireSettings_organizationId_key" ON "QuestionnaireSettings"("organizationId");

-- CreateIndex
CREATE UNIQUE INDEX "BIAConfiguration_organizationId_key" ON "BIAConfiguration"("organizationId");

-- CreateIndex
CREATE INDEX "BIAImpactCategory_configurationId_idx" ON "BIAImpactCategory"("configurationId");

-- CreateIndex
CREATE INDEX "BIAImpactCategory_configurationId_isActive_sortOrder_idx" ON "BIAImpactCategory"("configurationId", "isActive", "sortOrder");

-- CreateIndex
CREATE UNIQUE INDEX "BIAImpactCategory_configurationId_name_key" ON "BIAImpactCategory"("configurationId", "name");

-- CreateIndex
CREATE INDEX "BIATierDefinition_configurationId_idx" ON "BIATierDefinition"("configurationId");

-- CreateIndex
CREATE INDEX "BIATierDefinition_configurationId_isActive_sortOrder_idx" ON "BIATierDefinition"("configurationId", "isActive", "sortOrder");

-- CreateIndex
CREATE UNIQUE INDEX "BIATierDefinition_configurationId_name_key" ON "BIATierDefinition"("configurationId", "name");

-- CreateIndex
CREATE UNIQUE INDEX "BIATierDefinition_configurationId_tierLevel_key" ON "BIATierDefinition"("configurationId", "tierLevel");

-- CreateIndex
CREATE INDEX "BIATierCriteria_categoryId_idx" ON "BIATierCriteria"("categoryId");

-- CreateIndex
CREATE INDEX "BIATierCriteria_tierId_idx" ON "BIATierCriteria"("tierId");

-- CreateIndex
CREATE UNIQUE INDEX "BIATierCriteria_categoryId_tierId_key" ON "BIATierCriteria"("categoryId", "tierId");

-- CreateIndex
CREATE INDEX "BIATimePeriod_configurationId_idx" ON "BIATimePeriod"("configurationId");

-- CreateIndex
CREATE INDEX "BIATimePeriod_configurationId_isActive_sortOrder_idx" ON "BIATimePeriod"("configurationId", "isActive", "sortOrder");

-- CreateIndex
CREATE UNIQUE INDEX "BIATimePeriod_configurationId_label_key" ON "BIATimePeriod"("configurationId", "label");

-- CreateIndex
CREATE INDEX "BusinessFunction_organizationId_idx" ON "BusinessFunction"("organizationId");

-- CreateIndex
CREATE UNIQUE INDEX "BusinessFunction_organizationId_identifier_key" ON "BusinessFunction"("organizationId", "identifier");

-- CreateIndex
CREATE UNIQUE INDEX "BusinessFunction_organizationId_name_key" ON "BusinessFunction"("organizationId", "name");

-- CreateIndex
CREATE INDEX "BusinessProcess_organizationId_idx" ON "BusinessProcess"("organizationId");

-- CreateIndex
CREATE INDEX "BusinessProcess_organizationId_status_idx" ON "BusinessProcess"("organizationId", "status");

-- CreateIndex
CREATE INDEX "BusinessProcess_organizationId_businessFunctionId_idx" ON "BusinessProcess"("organizationId", "businessFunctionId");

-- CreateIndex
CREATE INDEX "BusinessProcess_organizationId_ownerId_idx" ON "BusinessProcess"("organizationId", "ownerId");

-- CreateIndex
CREATE INDEX "BusinessProcess_organizationId_calculatedTierId_idx" ON "BusinessProcess"("organizationId", "calculatedTierId");

-- CreateIndex
CREATE INDEX "BusinessProcess_organizationId_assessmentStatus_idx" ON "BusinessProcess"("organizationId", "assessmentStatus");

-- CreateIndex
CREATE INDEX "BusinessProcess_ownerId_idx" ON "BusinessProcess"("ownerId");

-- CreateIndex
CREATE UNIQUE INDEX "BusinessProcess_organizationId_identifier_key" ON "BusinessProcess"("organizationId", "identifier");

-- CreateIndex
CREATE INDEX "BIAImpactScore_processId_idx" ON "BIAImpactScore"("processId");

-- CreateIndex
CREATE INDEX "BIAImpactScore_categoryId_idx" ON "BIAImpactScore"("categoryId");

-- CreateIndex
CREATE UNIQUE INDEX "BIAImpactScore_processId_categoryId_key" ON "BIAImpactScore"("processId", "categoryId");

-- CreateIndex
CREATE INDEX "BIATimeImpactScore_processId_idx" ON "BIATimeImpactScore"("processId");

-- CreateIndex
CREATE INDEX "BIATimeImpactScore_categoryId_idx" ON "BIATimeImpactScore"("categoryId");

-- CreateIndex
CREATE INDEX "BIATimeImpactScore_timePeriodId_idx" ON "BIATimeImpactScore"("timePeriodId");

-- CreateIndex
CREATE UNIQUE INDEX "BIATimeImpactScore_processId_categoryId_timePeriodId_key" ON "BIATimeImpactScore"("processId", "categoryId", "timePeriodId");

-- CreateIndex
CREATE INDEX "BusinessProcessDependency_upstreamProcessId_idx" ON "BusinessProcessDependency"("upstreamProcessId");

-- CreateIndex
CREATE INDEX "BusinessProcessDependency_downstreamProcessId_idx" ON "BusinessProcessDependency"("downstreamProcessId");

-- CreateIndex
CREATE UNIQUE INDEX "BusinessProcessDependency_upstreamProcessId_downstreamProce_key" ON "BusinessProcessDependency"("upstreamProcessId", "downstreamProcessId");

-- CreateIndex
CREATE INDEX "BusinessProcessVendor_processId_idx" ON "BusinessProcessVendor"("processId");

-- CreateIndex
CREATE INDEX "BusinessProcessVendor_vendorId_idx" ON "BusinessProcessVendor"("vendorId");

-- CreateIndex
CREATE UNIQUE INDEX "BusinessProcessVendor_processId_vendorId_key" ON "BusinessProcessVendor"("processId", "vendorId");

-- CreateIndex
CREATE INDEX "BusinessProcessRisk_processId_idx" ON "BusinessProcessRisk"("processId");

-- CreateIndex
CREATE INDEX "BusinessProcessRisk_riskId_idx" ON "BusinessProcessRisk"("riskId");

-- CreateIndex
CREATE UNIQUE INDEX "BusinessProcessRisk_processId_riskId_key" ON "BusinessProcessRisk"("processId", "riskId");

-- CreateIndex
CREATE INDEX "BIAAssessmentRequest_processId_idx" ON "BIAAssessmentRequest"("processId");

-- CreateIndex
CREATE INDEX "BIAAssessmentRequest_requestedById_idx" ON "BIAAssessmentRequest"("requestedById");

-- CreateIndex
CREATE INDEX "BIAAssessmentRequest_status_idx" ON "BIAAssessmentRequest"("status");

-- CreateIndex
CREATE INDEX "AssetOwner_organizationId_idx" ON "AssetOwner"("organizationId");

-- CreateIndex
CREATE UNIQUE INDEX "AssetOwner_organizationId_name_key" ON "AssetOwner"("organizationId", "name");

-- CreateIndex
CREATE INDEX "Asset_organizationId_idx" ON "Asset"("organizationId");

-- CreateIndex
CREATE INDEX "Asset_organizationId_status_idx" ON "Asset"("organizationId", "status");

-- CreateIndex
CREATE INDEX "Asset_organizationId_type_idx" ON "Asset"("organizationId", "type");

-- CreateIndex
CREATE INDEX "Asset_organizationId_calculatedTierId_idx" ON "Asset"("organizationId", "calculatedTierId");

-- CreateIndex
CREATE INDEX "Asset_ownerId_idx" ON "Asset"("ownerId");

-- CreateIndex
CREATE INDEX "Asset_businessUnitId_idx" ON "Asset"("businessUnitId");

-- CreateIndex
CREATE UNIQUE INDEX "Asset_organizationId_identifier_key" ON "Asset"("organizationId", "identifier");

-- CreateIndex
CREATE INDEX "BusinessProcessAsset_businessProcessId_idx" ON "BusinessProcessAsset"("businessProcessId");

-- CreateIndex
CREATE INDEX "BusinessProcessAsset_assetId_idx" ON "BusinessProcessAsset"("assetId");

-- CreateIndex
CREATE UNIQUE INDEX "BusinessProcessAsset_businessProcessId_assetId_key" ON "BusinessProcessAsset"("businessProcessId", "assetId");

-- CreateIndex
CREATE INDEX "SystemContingencyBIA_organizationId_idx" ON "SystemContingencyBIA"("organizationId");

-- CreateIndex
CREATE INDEX "SystemContingencyBIA_assetId_idx" ON "SystemContingencyBIA"("assetId");

-- CreateIndex
CREATE INDEX "SystemContingencyBIA_businessProcessId_idx" ON "SystemContingencyBIA"("businessProcessId");

-- CreateIndex
CREATE INDEX "ContingencyProcess_biaId_idx" ON "ContingencyProcess"("biaId");

-- CreateIndex
CREATE INDEX "ContingencyProcessImpact_processId_idx" ON "ContingencyProcessImpact"("processId");

-- CreateIndex
CREATE UNIQUE INDEX "ContingencyProcessImpact_processId_biaImpactCategoryId_key" ON "ContingencyProcessImpact"("processId", "biaImpactCategoryId");

-- CreateIndex
CREATE INDEX "ContingencyResource_biaId_idx" ON "ContingencyResource"("biaId");

-- CreateIndex
CREATE INDEX "ContingencyRecoveryPriority_biaId_idx" ON "ContingencyRecoveryPriority"("biaId");

-- CreateIndex
CREATE INDEX "Engagement_organizationId_status_idx" ON "Engagement"("organizationId", "status");

-- CreateIndex
CREATE INDEX "Engagement_organizationId_assessmentKind_assessmentId_idx" ON "Engagement"("organizationId", "assessmentKind", "assessmentId");

-- CreateIndex
CREATE UNIQUE INDEX "Engagement_organizationId_identifier_key" ON "Engagement"("organizationId", "identifier");

-- CreateIndex
CREATE UNIQUE INDEX "Engagement_organizationId_assessmentKind_assessmentId_key" ON "Engagement"("organizationId", "assessmentKind", "assessmentId");

-- CreateIndex
CREATE INDEX "EngagementSession_engagementId_idx" ON "EngagementSession"("engagementId");

-- CreateIndex
CREATE INDEX "EngagementStakeholder_engagementId_idx" ON "EngagementStakeholder"("engagementId");

-- CreateIndex
CREATE INDEX "EngagementEvidenceRequest_engagementId_idx" ON "EngagementEvidenceRequest"("engagementId");

-- CreateIndex
CREATE INDEX "Pathway_organizationId_idx" ON "Pathway"("organizationId");

-- CreateIndex
CREATE INDEX "Pathway_organizationId_assessmentKind_assessmentId_idx" ON "Pathway"("organizationId", "assessmentKind", "assessmentId");

-- CreateIndex
CREATE INDEX "PathwayAssessmentLink_pathwayId_idx" ON "PathwayAssessmentLink"("pathwayId");

-- CreateIndex
CREATE INDEX "PathwayAssessmentLink_organizationId_assessmentKind_assessm_idx" ON "PathwayAssessmentLink"("organizationId", "assessmentKind", "assessmentId");

-- CreateIndex
CREATE UNIQUE INDEX "PathwayAssessmentLink_pathwayId_assessmentKind_assessmentId_key" ON "PathwayAssessmentLink"("pathwayId", "assessmentKind", "assessmentId");

-- CreateIndex
CREATE INDEX "PathwayFinding_pathwayId_idx" ON "PathwayFinding"("pathwayId");

-- CreateIndex
CREATE INDEX "PathwayFinding_findingId_idx" ON "PathwayFinding"("findingId");

-- CreateIndex
CREATE UNIQUE INDEX "PathwayFinding_pathwayId_findingId_key" ON "PathwayFinding"("pathwayId", "findingId");

-- CreateIndex
CREATE INDEX "PathwayRisk_pathwayId_idx" ON "PathwayRisk"("pathwayId");

-- CreateIndex
CREATE INDEX "PathwayRisk_riskId_idx" ON "PathwayRisk"("riskId");

-- CreateIndex
CREATE UNIQUE INDEX "PathwayRisk_pathwayId_riskId_key" ON "PathwayRisk"("pathwayId", "riskId");

-- CreateIndex
CREATE INDEX "PathwayStep_pathwayId_idx" ON "PathwayStep"("pathwayId");

-- CreateIndex
CREATE INDEX "PathwayStep_findingId_idx" ON "PathwayStep"("findingId");

-- CreateIndex
CREATE INDEX "PathwayStep_riskId_idx" ON "PathwayStep"("riskId");

-- CreateIndex
CREATE INDEX "RiskFindingLink_riskId_idx" ON "RiskFindingLink"("riskId");

-- CreateIndex
CREATE INDEX "RiskFindingLink_findingId_idx" ON "RiskFindingLink"("findingId");

-- CreateIndex
CREATE UNIQUE INDEX "RiskFindingLink_riskId_findingId_key" ON "RiskFindingLink"("riskId", "findingId");

-- CreateIndex
CREATE INDEX "ActionPlanItem_organizationId_assessmentKind_assessmentId_idx" ON "ActionPlanItem"("organizationId", "assessmentKind", "assessmentId");

-- CreateIndex
CREATE UNIQUE INDEX "ActionPlanItem_organizationId_identifier_key" ON "ActionPlanItem"("organizationId", "identifier");

-- CreateIndex
CREATE INDEX "ActionPlanItemFinding_actionPlanItemId_idx" ON "ActionPlanItemFinding"("actionPlanItemId");

-- CreateIndex
CREATE INDEX "ActionPlanItemFinding_findingId_idx" ON "ActionPlanItemFinding"("findingId");

-- CreateIndex
CREATE UNIQUE INDEX "ActionPlanItemFinding_actionPlanItemId_findingId_key" ON "ActionPlanItemFinding"("actionPlanItemId", "findingId");

-- CreateIndex
CREATE INDEX "PathwayStepMember_stepId_idx" ON "PathwayStepMember"("stepId");

-- CreateIndex
CREATE INDEX "PathwayStepMember_findingId_idx" ON "PathwayStepMember"("findingId");

-- CreateIndex
CREATE INDEX "PathwayStepMember_riskId_idx" ON "PathwayStepMember"("riskId");

-- CreateIndex
CREATE INDEX "CompliancePlan_organizationId_idx" ON "CompliancePlan"("organizationId");

-- CreateIndex
CREATE INDEX "CompliancePlan_organizationId_status_idx" ON "CompliancePlan"("organizationId", "status");

-- CreateIndex
CREATE INDEX "CompliancePlanItem_organizationId_idx" ON "CompliancePlanItem"("organizationId");

-- CreateIndex
CREATE INDEX "CompliancePlanItem_planId_idx" ON "CompliancePlanItem"("planId");

-- CreateIndex
CREATE INDEX "CompliancePlanItem_planId_status_idx" ON "CompliancePlanItem"("planId", "status");

-- CreateIndex
CREATE UNIQUE INDEX "CompliancePlanItem_planId_controlKind_controlId_key" ON "CompliancePlanItem"("planId", "controlKind", "controlId");

-- CreateIndex
CREATE INDEX "_ObjectiveLinkedEvidence_B_index" ON "_ObjectiveLinkedEvidence"("B");

-- CreateIndex
CREATE INDEX "_ObjectiveLinkedRisks_B_index" ON "_ObjectiveLinkedRisks"("B");

-- CreateIndex
CREATE INDEX "_ObjectiveLinkedControls_B_index" ON "_ObjectiveLinkedControls"("B");

-- CreateIndex
CREATE INDEX "_FindingAffectedBUs_B_index" ON "_FindingAffectedBUs"("B");

-- AddForeignKey
ALTER TABLE "Account" ADD CONSTRAINT "Account_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AuditLog" ADD CONSTRAINT "AuditLog_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AuditLog" ADD CONSTRAINT "AuditLog_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Control" ADD CONSTRAINT "Control_frameworkId_fkey" FOREIGN KEY ("frameworkId") REFERENCES "Framework"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Control" ADD CONSTRAINT "Control_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Control" ADD CONSTRAINT "Control_parentControlId_fkey" FOREIGN KEY ("parentControlId") REFERENCES "Control"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlDomainMapping" ADD CONSTRAINT "ControlDomainMapping_controlDomainId_fkey" FOREIGN KEY ("controlDomainId") REFERENCES "ControlDomain"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Evidence" ADD CONSTRAINT "Evidence_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Evidence" ADD CONSTRAINT "Evidence_uploadedBy_fkey" FOREIGN KEY ("uploadedBy") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Evidence" ADD CONSTRAINT "Evidence_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EvidenceVersion" ADD CONSTRAINT "EvidenceVersion_evidenceId_fkey" FOREIGN KEY ("evidenceId") REFERENCES "Evidence"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EvidenceVersion" ADD CONSTRAINT "EvidenceVersion_uploadedById_fkey" FOREIGN KEY ("uploadedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EvidenceControlDomain" ADD CONSTRAINT "EvidenceControlDomain_controlDomainId_fkey" FOREIGN KEY ("controlDomainId") REFERENCES "ControlDomain"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EvidenceControlDomain" ADD CONSTRAINT "EvidenceControlDomain_evidenceId_fkey" FOREIGN KEY ("evidenceId") REFERENCES "Evidence"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlDomainControl" ADD CONSTRAINT "ControlDomainControl_controlDomainId_fkey" FOREIGN KEY ("controlDomainId") REFERENCES "ControlDomain"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlDomainControl" ADD CONSTRAINT "ControlDomainControl_controlId_fkey" FOREIGN KEY ("controlId") REFERENCES "Control"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlDomainStandardControl" ADD CONSTRAINT "ControlDomainStandardControl_controlDomainId_fkey" FOREIGN KEY ("controlDomainId") REFERENCES "ControlDomain"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlDomainStandardControl" ADD CONSTRAINT "ControlDomainStandardControl_standardControlId_fkey" FOREIGN KEY ("standardControlId") REFERENCES "StandardControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlDomainMaturityDomain" ADD CONSTRAINT "ControlDomainMaturityDomain_controlDomainId_fkey" FOREIGN KEY ("controlDomainId") REFERENCES "ControlDomain"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlDomainMaturityDomain" ADD CONSTRAINT "ControlDomainMaturityDomain_maturityDomainId_fkey" FOREIGN KEY ("maturityDomainId") REFERENCES "MaturityDomain"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Framework" ADD CONSTRAINT "Framework_activatedBy_fkey" FOREIGN KEY ("activatedBy") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Framework" ADD CONSTRAINT "Framework_deactivatedBy_fkey" FOREIGN KEY ("deactivatedBy") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Framework" ADD CONSTRAINT "Framework_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Organization" ADD CONSTRAINT "Organization_baseFrameworkId_fkey" FOREIGN KEY ("baseFrameworkId") REFERENCES "Framework"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Organization" ADD CONSTRAINT "Organization_baseStandardId_fkey" FOREIGN KEY ("baseStandardId") REFERENCES "Standard"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrganizationMembership" ADD CONSTRAINT "OrganizationMembership_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrganizationMembership" ADD CONSTRAINT "OrganizationMembership_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Strategy" ADD CONSTRAINT "Strategy_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Strategy" ADD CONSTRAINT "Strategy_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Strategy" ADD CONSTRAINT "Strategy_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Goal" ADD CONSTRAINT "Goal_strategyId_fkey" FOREIGN KEY ("strategyId") REFERENCES "Strategy"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Goal" ADD CONSTRAINT "Goal_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Goal" ADD CONSTRAINT "Goal_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Objective" ADD CONSTRAINT "Objective_goalId_fkey" FOREIGN KEY ("goalId") REFERENCES "Goal"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Objective" ADD CONSTRAINT "Objective_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObjectiveAssignee" ADD CONSTRAINT "ObjectiveAssignee_objectiveId_fkey" FOREIGN KEY ("objectiveId") REFERENCES "Objective"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObjectiveAssignee" ADD CONSTRAINT "ObjectiveAssignee_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Comment" ADD CONSTRAINT "Comment_authorId_fkey" FOREIGN KEY ("authorId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Comment" ADD CONSTRAINT "Comment_goalId_fkey" FOREIGN KEY ("goalId") REFERENCES "Goal"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Comment" ADD CONSTRAINT "Comment_objectiveId_fkey" FOREIGN KEY ("objectiveId") REFERENCES "Objective"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StrategyHistory" ADD CONSTRAINT "StrategyHistory_strategyId_fkey" FOREIGN KEY ("strategyId") REFERENCES "Strategy"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StrategyHistory" ADD CONSTRAINT "StrategyHistory_changedById_fkey" FOREIGN KEY ("changedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GoalHistory" ADD CONSTRAINT "GoalHistory_goalId_fkey" FOREIGN KEY ("goalId") REFERENCES "Goal"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GoalHistory" ADD CONSTRAINT "GoalHistory_changedById_fkey" FOREIGN KEY ("changedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObjectiveHistory" ADD CONSTRAINT "ObjectiveHistory_objectiveId_fkey" FOREIGN KEY ("objectiveId") REFERENCES "Objective"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObjectiveHistory" ADD CONSTRAINT "ObjectiveHistory_changedById_fkey" FOREIGN KEY ("changedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessmentType" ADD CONSTRAINT "AssessmentType_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessmentTask" ADD CONSTRAINT "AssessmentTask_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessmentTask" ADD CONSTRAINT "AssessmentTask_assignedToId_fkey" FOREIGN KEY ("assignedToId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessmentTask" ADD CONSTRAINT "AssessmentTask_assignedById_fkey" FOREIGN KEY ("assignedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessmentTask" ADD CONSTRAINT "AssessmentTask_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessmentTask" ADD CONSTRAINT "AssessmentTask_assessmentTypeId_fkey" FOREIGN KEY ("assessmentTypeId") REFERENCES "AssessmentType"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskMatrixTemplate" ADD CONSTRAINT "RiskMatrixTemplate_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskMatrixTemplate" ADD CONSTRAINT "RiskMatrixTemplate_currentVersionId_fkey" FOREIGN KEY ("currentVersionId") REFERENCES "RiskMatrixVersion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskMatrixVersion" ADD CONSTRAINT "RiskMatrixVersion_templateId_fkey" FOREIGN KEY ("templateId") REFERENCES "RiskMatrixTemplate"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskMatrixVersion" ADD CONSTRAINT "RiskMatrixVersion_publishedBy_fkey" FOREIGN KEY ("publishedBy") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessUnit" ADD CONSTRAINT "BusinessUnit_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "BusinessUnit"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessUnit" ADD CONSTRAINT "BusinessUnit_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Person" ADD CONSTRAINT "Person_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Person" ADD CONSTRAINT "Person_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessUnitFramework" ADD CONSTRAINT "BusinessUnitFramework_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessUnitFramework" ADD CONSTRAINT "BusinessUnitFramework_frameworkId_fkey" FOREIGN KEY ("frameworkId") REFERENCES "Framework"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessUnitFramework" ADD CONSTRAINT "BusinessUnitFramework_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessUnitFramework" ADD CONSTRAINT "BusinessUnitFramework_assignedById_fkey" FOREIGN KEY ("assignedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_templateId_fkey" FOREIGN KEY ("templateId") REFERENCES "RiskTemplate"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_itOwnerId_fkey" FOREIGN KEY ("itOwnerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_businessOwnerId_fkey" FOREIGN KEY ("businessOwnerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_controlDomainId_fkey" FOREIGN KEY ("controlDomainId") REFERENCES "ControlDomain"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_assignedById_fkey" FOREIGN KEY ("assignedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_assessorId_fkey" FOREIGN KEY ("assessorId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_assessmentCreatedById_fkey" FOREIGN KEY ("assessmentCreatedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_assessmentReviewerId_fkey" FOREIGN KEY ("assessmentReviewerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_remediationVerifiedById_fkey" FOREIGN KEY ("remediationVerifiedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_initialAccessVectorId_fkey" FOREIGN KEY ("initialAccessVectorId") REFERENCES "MitreTechnique"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_sourceComplianceAssessmentId_fkey" FOREIGN KEY ("sourceComplianceAssessmentId") REFERENCES "ComplianceAssessment"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_assessmentId_fkey" FOREIGN KEY ("assessmentId") REFERENCES "RiskAssessment"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_sourceRiskAssessmentQuestionId_fkey" FOREIGN KEY ("sourceRiskAssessmentQuestionId") REFERENCES "RiskAssessmentQuestion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_enterpriseRiskId_fkey" FOREIGN KEY ("enterpriseRiskId") REFERENCES "EnterpriseRisk"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_assessmentTaskId_fkey" FOREIGN KEY ("assessmentTaskId") REFERENCES "AssessmentTask"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_discoveryProjectId_fkey" FOREIGN KEY ("discoveryProjectId") REFERENCES "RiskAssessmentProject"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_acceptedById_fkey" FOREIGN KEY ("acceptedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_vendorId_fkey" FOREIGN KEY ("vendorId") REFERENCES "Vendor"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Risk" ADD CONSTRAINT "Risk_vendorAssessmentId_fkey" FOREIGN KEY ("vendorAssessmentId") REFERENCES "VendorAssessment"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskEvidence" ADD CONSTRAINT "RiskEvidence_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskEvidence" ADD CONSTRAINT "RiskEvidence_evidenceId_fkey" FOREIGN KEY ("evidenceId") REFERENCES "Evidence"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskEvidence" ADD CONSTRAINT "RiskEvidence_linkedById_fkey" FOREIGN KEY ("linkedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskStatusHistory" ADD CONSTRAINT "RiskStatusHistory_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskStatusHistory" ADD CONSTRAINT "RiskStatusHistory_changedById_fkey" FOREIGN KEY ("changedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskStatusHistory" ADD CONSTRAINT "RiskStatusHistory_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskComment" ADD CONSTRAINT "RiskComment_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskComment" ADD CONSTRAINT "RiskComment_authorId_fkey" FOREIGN KEY ("authorId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskComment" ADD CONSTRAINT "RiskComment_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProjectComment" ADD CONSTRAINT "RiskAssessmentProjectComment_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProjectComment" ADD CONSTRAINT "RiskAssessmentProjectComment_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "RiskAssessmentProject"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProjectComment" ADD CONSTRAINT "RiskAssessmentProjectComment_authorId_fkey" FOREIGN KEY ("authorId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RemediationOption" ADD CONSTRAINT "RemediationOption_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RemediationOption" ADD CONSTRAINT "RemediationOption_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RemediationOption" ADD CONSTRAINT "RemediationOption_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RemediationOption" ADD CONSTRAINT "RemediationOption_selectedById_fkey" FOREIGN KEY ("selectedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RemediationOption" ADD CONSTRAINT "RemediationOption_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RemediationOption" ADD CONSTRAINT "RemediationOption_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EnterpriseRisk" ADD CONSTRAINT "EnterpriseRisk_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EnterpriseRisk" ADD CONSTRAINT "EnterpriseRisk_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EnterpriseRisk" ADD CONSTRAINT "EnterpriseRisk_matrixVersionId_fkey" FOREIGN KEY ("matrixVersionId") REFERENCES "RiskMatrixVersion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EnterpriseRiskSeveritySnapshot" ADD CONSTRAINT "EnterpriseRiskSeveritySnapshot_enterpriseRiskId_fkey" FOREIGN KEY ("enterpriseRiskId") REFERENCES "EnterpriseRisk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EnterpriseRiskReview" ADD CONSTRAINT "EnterpriseRiskReview_enterpriseRiskId_fkey" FOREIGN KEY ("enterpriseRiskId") REFERENCES "EnterpriseRisk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EnterpriseRiskReview" ADD CONSTRAINT "EnterpriseRiskReview_reviewerId_fkey" FOREIGN KEY ("reviewerId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Session" ADD CONSTRAINT "Session_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "User" ADD CONSTRAINT "User_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "User" ADD CONSTRAINT "User_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskTemplate" ADD CONSTRAINT "RiskTemplate_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EvidenceRequest" ADD CONSTRAINT "EvidenceRequest_recipientUserId_fkey" FOREIGN KEY ("recipientUserId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EvidenceRequest" ADD CONSTRAINT "EvidenceRequest_requestedById_fkey" FOREIGN KEY ("requestedById") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EvidenceRequest" ADD CONSTRAINT "EvidenceRequest_evidenceId_fkey" FOREIGN KEY ("evidenceId") REFERENCES "Evidence"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EvidenceRequest" ADD CONSTRAINT "EvidenceRequest_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FrameworkCoverage" ADD CONSTRAINT "FrameworkCoverage_frameworkId_fkey" FOREIGN KEY ("frameworkId") REFERENCES "Framework"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FrameworkCoverage" ADD CONSTRAINT "FrameworkCoverage_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FrameworkCoverage" ADD CONSTRAINT "FrameworkCoverage_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CoverageHistory" ADD CONSTRAINT "CoverageHistory_frameworkId_fkey" FOREIGN KEY ("frameworkId") REFERENCES "Framework"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CoverageHistory" ADD CONSTRAINT "CoverageHistory_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CoverageHistory" ADD CONSTRAINT "CoverageHistory_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_createdBy_fkey" FOREIGN KEY ("createdBy") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_triagedBy_fkey" FOREIGN KEY ("triagedBy") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_assigneeId_fkey" FOREIGN KEY ("assigneeId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_duplicateOfId_fkey" FOREIGN KEY ("duplicateOfId") REFERENCES "Finding"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_enterpriseRiskId_fkey" FOREIGN KEY ("enterpriseRiskId") REFERENCES "EnterpriseRisk"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_controlDomainId_fkey" FOREIGN KEY ("controlDomainId") REFERENCES "ControlDomain"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_initialAccessVectorId_fkey" FOREIGN KEY ("initialAccessVectorId") REFERENCES "MitreTechnique"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_vendorId_fkey" FOREIGN KEY ("vendorId") REFERENCES "Vendor"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_vendorAssessmentId_fkey" FOREIGN KEY ("vendorAssessmentId") REFERENCES "VendorAssessment"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_questionnaireResponseId_fkey" FOREIGN KEY ("questionnaireResponseId") REFERENCES "QuestionnaireResponse"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_sourceMaturityAssessmentId_fkey" FOREIGN KEY ("sourceMaturityAssessmentId") REFERENCES "MaturityAssessment"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_sourceMaturityDomainId_fkey" FOREIGN KEY ("sourceMaturityDomainId") REFERENCES "MaturityDomain"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_sourceComplianceAssessmentId_fkey" FOREIGN KEY ("sourceComplianceAssessmentId") REFERENCES "ComplianceAssessment"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_sourceRiskAssessmentQuestionId_fkey" FOREIGN KEY ("sourceRiskAssessmentQuestionId") REFERENCES "RiskAssessmentQuestion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finding" ADD CONSTRAINT "Finding_discoveryProjectId_fkey" FOREIGN KEY ("discoveryProjectId") REFERENCES "RiskAssessmentProject"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessment" ADD CONSTRAINT "RiskAssessment_assessmentTypeId_fkey" FOREIGN KEY ("assessmentTypeId") REFERENCES "AssessmentType"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessment" ADD CONSTRAINT "RiskAssessment_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessment" ADD CONSTRAINT "RiskAssessment_createdBy_fkey" FOREIGN KEY ("createdBy") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessment" ADD CONSTRAINT "RiskAssessment_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessment" ADD CONSTRAINT "RiskAssessment_approvedBy_fkey" FOREIGN KEY ("approvedBy") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessment" ADD CONSTRAINT "RiskAssessment_businessOwnerId_fkey" FOREIGN KEY ("businessOwnerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessment" ADD CONSTRAINT "RiskAssessment_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessment" ADD CONSTRAINT "RiskAssessment_performedById_fkey" FOREIGN KEY ("performedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessment" ADD CONSTRAINT "RiskAssessment_riskOwnerId_fkey" FOREIGN KEY ("riskOwnerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskScenario" ADD CONSTRAINT "RiskScenario_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskScenario" ADD CONSTRAINT "RiskScenario_assessmentId_fkey" FOREIGN KEY ("assessmentId") REFERENCES "RiskAssessment"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskRegisterEntry" ADD CONSTRAINT "RiskRegisterEntry_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskRegisterEntry" ADD CONSTRAINT "RiskRegisterEntry_assessmentId_fkey" FOREIGN KEY ("assessmentId") REFERENCES "RiskAssessment"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskRegisterEntry" ADD CONSTRAINT "RiskRegisterEntry_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskRegisterEntry" ADD CONSTRAINT "RiskRegisterEntry_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskRegisterEntry" ADD CONSTRAINT "RiskRegisterEntry_closedBy_fkey" FOREIGN KEY ("closedBy") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskRegisterStatusHistory" ADD CONSTRAINT "RiskRegisterStatusHistory_entryId_fkey" FOREIGN KEY ("entryId") REFERENCES "RiskRegisterEntry"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskRegisterStatusHistory" ADD CONSTRAINT "RiskRegisterStatusHistory_changedById_fkey" FOREIGN KEY ("changedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskControlLink" ADD CONSTRAINT "RiskControlLink_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskControlLink" ADD CONSTRAINT "RiskControlLink_controlId_fkey" FOREIGN KEY ("controlId") REFERENCES "Control"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskControlLink" ADD CONSTRAINT "RiskControlLink_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingControlLink" ADD CONSTRAINT "FindingControlLink_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingControlLink" ADD CONSTRAINT "FindingControlLink_controlId_fkey" FOREIGN KEY ("controlId") REFERENCES "Control"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingControlLink" ADD CONSTRAINT "FindingControlLink_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingComment" ADD CONSTRAINT "FindingComment_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingComment" ADD CONSTRAINT "FindingComment_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingComment" ADD CONSTRAINT "FindingComment_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingEvidence" ADD CONSTRAINT "FindingEvidence_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingEvidence" ADD CONSTRAINT "FindingEvidence_evidenceId_fkey" FOREIGN KEY ("evidenceId") REFERENCES "Evidence"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingEvidence" ADD CONSTRAINT "FindingEvidence_attachedById_fkey" FOREIGN KEY ("attachedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingEvidence" ADD CONSTRAINT "FindingEvidence_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestionnaire" ADD CONSTRAINT "RiskAssessmentQuestionnaire_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestionnaire" ADD CONSTRAINT "RiskAssessmentQuestionnaire_riskAssessmentProjectId_fkey" FOREIGN KEY ("riskAssessmentProjectId") REFERENCES "RiskAssessmentProject"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestionnaire" ADD CONSTRAINT "RiskAssessmentQuestionnaire_templateId_fkey" FOREIGN KEY ("templateId") REFERENCES "QuestionnaireTemplate"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentSection" ADD CONSTRAINT "RiskAssessmentSection_questionnaireId_fkey" FOREIGN KEY ("questionnaireId") REFERENCES "RiskAssessmentQuestionnaire"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestion" ADD CONSTRAINT "RiskAssessmentQuestion_sectionId_fkey" FOREIGN KEY ("sectionId") REFERENCES "RiskAssessmentSection"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestion" ADD CONSTRAINT "RiskAssessmentQuestion_templateQuestionId_fkey" FOREIGN KEY ("templateQuestionId") REFERENCES "QuestionnaireQuestion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestion" ADD CONSTRAINT "RiskAssessmentQuestion_standardControlId_fkey" FOREIGN KEY ("standardControlId") REFERENCES "StandardControl"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestion" ADD CONSTRAINT "RiskAssessmentQuestion_organizationalControlId_fkey" FOREIGN KEY ("organizationalControlId") REFERENCES "OrganizationalControl"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestionEvidence" ADD CONSTRAINT "RiskAssessmentQuestionEvidence_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestionEvidence" ADD CONSTRAINT "RiskAssessmentQuestionEvidence_questionId_fkey" FOREIGN KEY ("questionId") REFERENCES "RiskAssessmentQuestion"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestionEvidence" ADD CONSTRAINT "RiskAssessmentQuestionEvidence_evidenceId_fkey" FOREIGN KEY ("evidenceId") REFERENCES "Evidence"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentQuestionEvidence" ADD CONSTRAINT "RiskAssessmentQuestionEvidence_attachedById_fkey" FOREIGN KEY ("attachedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskThreatStep" ADD CONSTRAINT "RiskThreatStep_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskThreatStep" ADD CONSTRAINT "RiskThreatStep_techniqueId_fkey" FOREIGN KEY ("techniqueId") REFERENCES "MitreTechnique"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingThreatStep" ADD CONSTRAINT "FindingThreatStep_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingThreatStep" ADD CONSTRAINT "FindingThreatStep_techniqueId_fkey" FOREIGN KEY ("techniqueId") REFERENCES "MitreTechnique"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingThreatObjective" ADD CONSTRAINT "FindingThreatObjective_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingThreatObjective" ADD CONSTRAINT "FindingThreatObjective_techniqueId_fkey" FOREIGN KEY ("techniqueId") REFERENCES "MitreTechnique"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskThreatObjective" ADD CONSTRAINT "RiskThreatObjective_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskThreatObjective" ADD CONSTRAINT "RiskThreatObjective_techniqueId_fkey" FOREIGN KEY ("techniqueId") REFERENCES "MitreTechnique"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskTreatment" ADD CONSTRAINT "RiskTreatment_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskTreatment" ADD CONSTRAINT "RiskTreatment_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskTreatment" ADD CONSTRAINT "RiskTreatment_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskTreatment" ADD CONSTRAINT "RiskTreatment_completedById_fkey" FOREIGN KEY ("completedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskTreatment" ADD CONSTRAINT "RiskTreatment_assignedToId_fkey" FOREIGN KEY ("assignedToId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskTreatment" ADD CONSTRAINT "RiskTreatment_treatmentBusinessUnitId_fkey" FOREIGN KEY ("treatmentBusinessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EmailQueue" ADD CONSTRAINT "EmailQueue_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MitreTechnique" ADD CONSTRAINT "MitreTechnique_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "MitreTechnique"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MitreTacticTechnique" ADD CONSTRAINT "MitreTacticTechnique_tacticId_fkey" FOREIGN KEY ("tacticId") REFERENCES "MitreTactic"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MitreTacticTechnique" ADD CONSTRAINT "MitreTacticTechnique_techniqueId_fkey" FOREIGN KEY ("techniqueId") REFERENCES "MitreTechnique"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrganizationalControl" ADD CONSTRAINT "OrganizationalControl_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrganizationalControl" ADD CONSTRAINT "OrganizationalControl_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlFrameworkMapping" ADD CONSTRAINT "OrgControlFrameworkMapping_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlFrameworkMapping" ADD CONSTRAINT "OrgControlFrameworkMapping_orgControlId_fkey" FOREIGN KEY ("orgControlId") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlFrameworkMapping" ADD CONSTRAINT "OrgControlFrameworkMapping_frameworkControlId_fkey" FOREIGN KEY ("frameworkControlId") REFERENCES "Control"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlFrameworkMapping" ADD CONSTRAINT "OrgControlFrameworkMapping_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlFrameworkMapping" ADD CONSTRAINT "OrgControlFrameworkMapping_reviewedById_fkey" FOREIGN KEY ("reviewedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlAssignment" ADD CONSTRAINT "OrgControlAssignment_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlAssignment" ADD CONSTRAINT "OrgControlAssignment_orgControlId_fkey" FOREIGN KEY ("orgControlId") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlAssignment" ADD CONSTRAINT "OrgControlAssignment_personId_fkey" FOREIGN KEY ("personId") REFERENCES "Person"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlAssignment" ADD CONSTRAINT "OrgControlAssignment_assignedById_fkey" FOREIGN KEY ("assignedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlEvidenceRequirement" ADD CONSTRAINT "OrgControlEvidenceRequirement_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlEvidenceRequirement" ADD CONSTRAINT "OrgControlEvidenceRequirement_orgControlId_fkey" FOREIGN KEY ("orgControlId") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlEvidenceRequirement" ADD CONSTRAINT "OrgControlEvidenceRequirement_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlEvidence" ADD CONSTRAINT "OrgControlEvidence_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlEvidence" ADD CONSTRAINT "OrgControlEvidence_orgControlId_fkey" FOREIGN KEY ("orgControlId") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlEvidence" ADD CONSTRAINT "OrgControlEvidence_evidenceId_fkey" FOREIGN KEY ("evidenceId") REFERENCES "Evidence"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlEvidence" ADD CONSTRAINT "OrgControlEvidence_evidenceRequirementId_fkey" FOREIGN KEY ("evidenceRequirementId") REFERENCES "OrgControlEvidenceRequirement"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlEvidence" ADD CONSTRAINT "OrgControlEvidence_testRecordId_fkey" FOREIGN KEY ("testRecordId") REFERENCES "OrgControlTestRecord"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlEvidence" ADD CONSTRAINT "OrgControlEvidence_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlTestRecord" ADD CONSTRAINT "OrgControlTestRecord_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlTestRecord" ADD CONSTRAINT "OrgControlTestRecord_orgControlId_fkey" FOREIGN KEY ("orgControlId") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlTestRecord" ADD CONSTRAINT "OrgControlTestRecord_testedById_fkey" FOREIGN KEY ("testedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlDeficiency" ADD CONSTRAINT "OrgControlDeficiency_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlDeficiency" ADD CONSTRAINT "OrgControlDeficiency_testRecordId_fkey" FOREIGN KEY ("testRecordId") REFERENCES "OrgControlTestRecord"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlDeficiency" ADD CONSTRAINT "OrgControlDeficiency_orgControlId_fkey" FOREIGN KEY ("orgControlId") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlDeficiency" ADD CONSTRAINT "OrgControlDeficiency_remediationOwnerId_fkey" FOREIGN KEY ("remediationOwnerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlException" ADD CONSTRAINT "OrgControlException_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlException" ADD CONSTRAINT "OrgControlException_orgControlId_fkey" FOREIGN KEY ("orgControlId") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlException" ADD CONSTRAINT "OrgControlException_compensatingOrgControlId_fkey" FOREIGN KEY ("compensatingOrgControlId") REFERENCES "OrganizationalControl"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlException" ADD CONSTRAINT "OrgControlException_requestedById_fkey" FOREIGN KEY ("requestedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlException" ADD CONSTRAINT "OrgControlException_approvedById_fkey" FOREIGN KEY ("approvedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlDependency" ADD CONSTRAINT "OrgControlDependency_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlDependency" ADD CONSTRAINT "OrgControlDependency_parentOrgControlId_fkey" FOREIGN KEY ("parentOrgControlId") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrgControlDependency" ADD CONSTRAINT "OrgControlDependency_childOrgControlId_fkey" FOREIGN KEY ("childOrgControlId") REFERENCES "OrganizationalControl"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskOrganizationalControl" ADD CONSTRAINT "RiskOrganizationalControl_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskOrganizationalControl" ADD CONSTRAINT "RiskOrganizationalControl_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskOrganizationalControl" ADD CONSTRAINT "RiskOrganizationalControl_organizationalControlId_fkey" FOREIGN KEY ("organizationalControlId") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskOrganizationalControl" ADD CONSTRAINT "RiskOrganizationalControl_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingOrganizationalControl" ADD CONSTRAINT "FindingOrganizationalControl_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingOrganizationalControl" ADD CONSTRAINT "FindingOrganizationalControl_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingOrganizationalControl" ADD CONSTRAINT "FindingOrganizationalControl_organizationalControlId_fkey" FOREIGN KEY ("organizationalControlId") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FindingOrganizationalControl" ADD CONSTRAINT "FindingOrganizationalControl_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Standard" ADD CONSTRAINT "Standard_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Standard" ADD CONSTRAINT "Standard_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Standard" ADD CONSTRAINT "Standard_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StandardControl" ADD CONSTRAINT "StandardControl_standardId_fkey" FOREIGN KEY ("standardId") REFERENCES "Standard"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StandardControlMapping" ADD CONSTRAINT "StandardControlMapping_standardControlId_fkey" FOREIGN KEY ("standardControlId") REFERENCES "StandardControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StandardControlMapping" ADD CONSTRAINT "StandardControlMapping_controlId_fkey" FOREIGN KEY ("controlId") REFERENCES "Control"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StandardControlMapping" ADD CONSTRAINT "StandardControlMapping_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FrameworkControlMapping" ADD CONSTRAINT "FrameworkControlMapping_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FrameworkControlMapping" ADD CONSTRAINT "FrameworkControlMapping_sourceControlId_fkey" FOREIGN KEY ("sourceControlId") REFERENCES "Control"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FrameworkControlMapping" ADD CONSTRAINT "FrameworkControlMapping_targetControlId_fkey" FOREIGN KEY ("targetControlId") REFERENCES "Control"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FrameworkControlMapping" ADD CONSTRAINT "FrameworkControlMapping_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlException" ADD CONSTRAINT "ControlException_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlException" ADD CONSTRAINT "ControlException_standardControlId_fkey" FOREIGN KEY ("standardControlId") REFERENCES "StandardControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlException" ADD CONSTRAINT "ControlException_requestedById_fkey" FOREIGN KEY ("requestedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlException" ADD CONSTRAINT "ControlException_approvedById_fkey" FOREIGN KEY ("approvedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityFramework" ADD CONSTRAINT "MaturityFramework_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityDomain" ADD CONSTRAINT "MaturityDomain_frameworkId_fkey" FOREIGN KEY ("frameworkId") REFERENCES "MaturityFramework"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityDomain" ADD CONSTRAINT "MaturityDomain_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "MaturityDomain"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityAssessment" ADD CONSTRAINT "MaturityAssessment_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityAssessment" ADD CONSTRAINT "MaturityAssessment_frameworkId_fkey" FOREIGN KEY ("frameworkId") REFERENCES "MaturityFramework"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityAssessment" ADD CONSTRAINT "MaturityAssessment_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityAssessment" ADD CONSTRAINT "MaturityAssessment_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityAssessment" ADD CONSTRAINT "MaturityAssessment_submittedBy_fkey" FOREIGN KEY ("submittedBy") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityAssessment" ADD CONSTRAINT "MaturityAssessment_approvedBy_fkey" FOREIGN KEY ("approvedBy") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityDomainScore" ADD CONSTRAINT "MaturityDomainScore_assessmentId_fkey" FOREIGN KEY ("assessmentId") REFERENCES "MaturityAssessment"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityDomainScore" ADD CONSTRAINT "MaturityDomainScore_domainId_fkey" FOREIGN KEY ("domainId") REFERENCES "MaturityDomain"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityDomainScore" ADD CONSTRAINT "MaturityDomainScore_assessedBy_fkey" FOREIGN KEY ("assessedBy") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessorAssignment" ADD CONSTRAINT "AssessorAssignment_assessmentId_fkey" FOREIGN KEY ("assessmentId") REFERENCES "MaturityAssessment"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessorAssignment" ADD CONSTRAINT "AssessorAssignment_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturitySnapshot" ADD CONSTRAINT "MaturitySnapshot_assessmentId_fkey" FOREIGN KEY ("assessmentId") REFERENCES "MaturityAssessment"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturitySnapshot" ADD CONSTRAINT "MaturitySnapshot_triggeredBy_fkey" FOREIGN KEY ("triggeredBy") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityQuestion" ADD CONSTRAINT "MaturityQuestion_frameworkId_fkey" FOREIGN KEY ("frameworkId") REFERENCES "MaturityFramework"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityQuestion" ADD CONSTRAINT "MaturityQuestion_domainId_fkey" FOREIGN KEY ("domainId") REFERENCES "MaturityDomain"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityQuestion" ADD CONSTRAINT "MaturityQuestion_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityQuestionResponse" ADD CONSTRAINT "MaturityQuestionResponse_assessmentId_fkey" FOREIGN KEY ("assessmentId") REFERENCES "MaturityAssessment"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityQuestionResponse" ADD CONSTRAINT "MaturityQuestionResponse_questionId_fkey" FOREIGN KEY ("questionId") REFERENCES "MaturityQuestion"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MaturityQuestionResponse" ADD CONSTRAINT "MaturityQuestionResponse_answeredBy_fkey" FOREIGN KEY ("answeredBy") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ComplianceAssessment" ADD CONSTRAINT "ComplianceAssessment_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ComplianceAssessment" ADD CONSTRAINT "ComplianceAssessment_frameworkId_fkey" FOREIGN KEY ("frameworkId") REFERENCES "Framework"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ComplianceAssessment" ADD CONSTRAINT "ComplianceAssessment_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ComplianceAssessment" ADD CONSTRAINT "ComplianceAssessment_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ComplianceAssessment" ADD CONSTRAINT "ComplianceAssessment_assessorId_fkey" FOREIGN KEY ("assessorId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ComplianceAssessment" ADD CONSTRAINT "ComplianceAssessment_submittedById_fkey" FOREIGN KEY ("submittedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ComplianceAssessment" ADD CONSTRAINT "ComplianceAssessment_approvedById_fkey" FOREIGN KEY ("approvedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlAssessmentScore" ADD CONSTRAINT "ControlAssessmentScore_assessmentId_fkey" FOREIGN KEY ("assessmentId") REFERENCES "ComplianceAssessment"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlAssessmentScore" ADD CONSTRAINT "ControlAssessmentScore_controlId_fkey" FOREIGN KEY ("controlId") REFERENCES "Control"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ControlAssessmentScore" ADD CONSTRAINT "ControlAssessmentScore_assessedById_fkey" FOREIGN KEY ("assessedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProject" ADD CONSTRAINT "RiskAssessmentProject_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProject" ADD CONSTRAINT "RiskAssessmentProject_assigneeId_fkey" FOREIGN KEY ("assigneeId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProject" ADD CONSTRAINT "RiskAssessmentProject_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProject" ADD CONSTRAINT "RiskAssessmentProject_reviewerId_fkey" FOREIGN KEY ("reviewerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProject" ADD CONSTRAINT "RiskAssessmentProject_riskOwnerId_fkey" FOREIGN KEY ("riskOwnerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProject" ADD CONSTRAINT "RiskAssessmentProject_parentAssessmentId_fkey" FOREIGN KEY ("parentAssessmentId") REFERENCES "RiskAssessmentProject"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProject" ADD CONSTRAINT "RiskAssessmentProject_matrixVersionId_fkey" FOREIGN KEY ("matrixVersionId") REFERENCES "RiskMatrixVersion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProject" ADD CONSTRAINT "RiskAssessmentProject_linkedAssetId_fkey" FOREIGN KEY ("linkedAssetId") REFERENCES "Asset"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskAssessmentProject" ADD CONSTRAINT "RiskAssessmentProject_linkedBusinessProcessId_fkey" FOREIGN KEY ("linkedBusinessProcessId") REFERENCES "BusinessProcess"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Vendor" ADD CONSTRAINT "Vendor_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Vendor" ADD CONSTRAINT "Vendor_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Vendor" ADD CONSTRAINT "Vendor_itOwnerId_fkey" FOREIGN KEY ("itOwnerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Vendor" ADD CONSTRAINT "Vendor_businessOwnerId_fkey" FOREIGN KEY ("businessOwnerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Vendor" ADD CONSTRAINT "Vendor_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VendorAssessment" ADD CONSTRAINT "VendorAssessment_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VendorAssessment" ADD CONSTRAINT "VendorAssessment_vendorId_fkey" FOREIGN KEY ("vendorId") REFERENCES "Vendor"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VendorAssessment" ADD CONSTRAINT "VendorAssessment_assessorId_fkey" FOREIGN KEY ("assessorId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VendorAssessment" ADD CONSTRAINT "VendorAssessment_completedById_fkey" FOREIGN KEY ("completedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VendorAssessment" ADD CONSTRAINT "VendorAssessment_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VendorAssessmentComment" ADD CONSTRAINT "VendorAssessmentComment_assessmentId_fkey" FOREIGN KEY ("assessmentId") REFERENCES "VendorAssessment"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VendorAssessmentComment" ADD CONSTRAINT "VendorAssessmentComment_authorId_fkey" FOREIGN KEY ("authorId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireTemplate" ADD CONSTRAINT "QuestionnaireTemplate_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireTemplate" ADD CONSTRAINT "QuestionnaireTemplate_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireSection" ADD CONSTRAINT "QuestionnaireSection_templateId_fkey" FOREIGN KEY ("templateId") REFERENCES "QuestionnaireTemplate"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireQuestion" ADD CONSTRAINT "QuestionnaireQuestion_sectionId_fkey" FOREIGN KEY ("sectionId") REFERENCES "QuestionnaireSection"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireQuestion" ADD CONSTRAINT "QuestionnaireQuestion_standardControlId_fkey" FOREIGN KEY ("standardControlId") REFERENCES "StandardControl"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireQuestion" ADD CONSTRAINT "QuestionnaireQuestion_organizationalControlId_fkey" FOREIGN KEY ("organizationalControlId") REFERENCES "OrganizationalControl"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionChoice" ADD CONSTRAINT "QuestionChoice_questionId_fkey" FOREIGN KEY ("questionId") REFERENCES "QuestionnaireQuestion"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessmentQuestionnaire" ADD CONSTRAINT "AssessmentQuestionnaire_assessmentId_fkey" FOREIGN KEY ("assessmentId") REFERENCES "VendorAssessment"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessmentQuestionnaire" ADD CONSTRAINT "AssessmentQuestionnaire_templateId_fkey" FOREIGN KEY ("templateId") REFERENCES "QuestionnaireTemplate"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssessmentQuestionnaire" ADD CONSTRAINT "AssessmentQuestionnaire_sentById_fkey" FOREIGN KEY ("sentById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireResponse" ADD CONSTRAINT "QuestionnaireResponse_questionnaireId_fkey" FOREIGN KEY ("questionnaireId") REFERENCES "AssessmentQuestionnaire"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireResponse" ADD CONSTRAINT "QuestionnaireResponse_questionId_fkey" FOREIGN KEY ("questionId") REFERENCES "QuestionnaireQuestion"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireResponse" ADD CONSTRAINT "QuestionnaireResponse_scoredById_fkey" FOREIGN KEY ("scoredById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireReminder" ADD CONSTRAINT "QuestionnaireReminder_questionnaireId_fkey" FOREIGN KEY ("questionnaireId") REFERENCES "AssessmentQuestionnaire"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "QuestionnaireSettings" ADD CONSTRAINT "QuestionnaireSettings_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIAConfiguration" ADD CONSTRAINT "BIAConfiguration_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIAImpactCategory" ADD CONSTRAINT "BIAImpactCategory_configurationId_fkey" FOREIGN KEY ("configurationId") REFERENCES "BIAConfiguration"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIATierDefinition" ADD CONSTRAINT "BIATierDefinition_configurationId_fkey" FOREIGN KEY ("configurationId") REFERENCES "BIAConfiguration"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIATierCriteria" ADD CONSTRAINT "BIATierCriteria_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "BIAImpactCategory"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIATierCriteria" ADD CONSTRAINT "BIATierCriteria_tierId_fkey" FOREIGN KEY ("tierId") REFERENCES "BIATierDefinition"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIATimePeriod" ADD CONSTRAINT "BIATimePeriod_configurationId_fkey" FOREIGN KEY ("configurationId") REFERENCES "BIAConfiguration"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessFunction" ADD CONSTRAINT "BusinessFunction_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessFunction" ADD CONSTRAINT "BusinessFunction_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcess" ADD CONSTRAINT "BusinessProcess_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcess" ADD CONSTRAINT "BusinessProcess_businessFunctionId_fkey" FOREIGN KEY ("businessFunctionId") REFERENCES "BusinessFunction"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcess" ADD CONSTRAINT "BusinessProcess_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcess" ADD CONSTRAINT "BusinessProcess_lastAssessedById_fkey" FOREIGN KEY ("lastAssessedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcess" ADD CONSTRAINT "BusinessProcess_calculatedTierId_fkey" FOREIGN KEY ("calculatedTierId") REFERENCES "BIATierDefinition"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcess" ADD CONSTRAINT "BusinessProcess_overrideTierId_fkey" FOREIGN KEY ("overrideTierId") REFERENCES "BIATierDefinition"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcess" ADD CONSTRAINT "BusinessProcess_overrideById_fkey" FOREIGN KEY ("overrideById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcess" ADD CONSTRAINT "BusinessProcess_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIAImpactScore" ADD CONSTRAINT "BIAImpactScore_processId_fkey" FOREIGN KEY ("processId") REFERENCES "BusinessProcess"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIAImpactScore" ADD CONSTRAINT "BIAImpactScore_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "BIAImpactCategory"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIATimeImpactScore" ADD CONSTRAINT "BIATimeImpactScore_processId_fkey" FOREIGN KEY ("processId") REFERENCES "BusinessProcess"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIATimeImpactScore" ADD CONSTRAINT "BIATimeImpactScore_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "BIAImpactCategory"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIATimeImpactScore" ADD CONSTRAINT "BIATimeImpactScore_timePeriodId_fkey" FOREIGN KEY ("timePeriodId") REFERENCES "BIATimePeriod"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcessDependency" ADD CONSTRAINT "BusinessProcessDependency_upstreamProcessId_fkey" FOREIGN KEY ("upstreamProcessId") REFERENCES "BusinessProcess"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcessDependency" ADD CONSTRAINT "BusinessProcessDependency_downstreamProcessId_fkey" FOREIGN KEY ("downstreamProcessId") REFERENCES "BusinessProcess"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcessVendor" ADD CONSTRAINT "BusinessProcessVendor_processId_fkey" FOREIGN KEY ("processId") REFERENCES "BusinessProcess"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcessVendor" ADD CONSTRAINT "BusinessProcessVendor_vendorId_fkey" FOREIGN KEY ("vendorId") REFERENCES "Vendor"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcessRisk" ADD CONSTRAINT "BusinessProcessRisk_processId_fkey" FOREIGN KEY ("processId") REFERENCES "BusinessProcess"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcessRisk" ADD CONSTRAINT "BusinessProcessRisk_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIAAssessmentRequest" ADD CONSTRAINT "BIAAssessmentRequest_processId_fkey" FOREIGN KEY ("processId") REFERENCES "BusinessProcess"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BIAAssessmentRequest" ADD CONSTRAINT "BIAAssessmentRequest_requestedById_fkey" FOREIGN KEY ("requestedById") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssetOwner" ADD CONSTRAINT "AssetOwner_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AssetOwner" ADD CONSTRAINT "AssetOwner_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Asset" ADD CONSTRAINT "Asset_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Asset" ADD CONSTRAINT "Asset_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "AssetOwner"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Asset" ADD CONSTRAINT "Asset_businessUnitId_fkey" FOREIGN KEY ("businessUnitId") REFERENCES "BusinessUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Asset" ADD CONSTRAINT "Asset_calculatedTierId_fkey" FOREIGN KEY ("calculatedTierId") REFERENCES "BIATierDefinition"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Asset" ADD CONSTRAINT "Asset_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcessAsset" ADD CONSTRAINT "BusinessProcessAsset_businessProcessId_fkey" FOREIGN KEY ("businessProcessId") REFERENCES "BusinessProcess"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcessAsset" ADD CONSTRAINT "BusinessProcessAsset_assetId_fkey" FOREIGN KEY ("assetId") REFERENCES "Asset"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BusinessProcessAsset" ADD CONSTRAINT "BusinessProcessAsset_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "HostnameConfig" ADD CONSTRAINT "HostnameConfig_updatedById_fkey" FOREIGN KEY ("updatedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SystemContingencyBIA" ADD CONSTRAINT "SystemContingencyBIA_assetId_fkey" FOREIGN KEY ("assetId") REFERENCES "Asset"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SystemContingencyBIA" ADD CONSTRAINT "SystemContingencyBIA_businessProcessId_fkey" FOREIGN KEY ("businessProcessId") REFERENCES "BusinessProcess"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContingencyProcess" ADD CONSTRAINT "ContingencyProcess_biaId_fkey" FOREIGN KEY ("biaId") REFERENCES "SystemContingencyBIA"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContingencyProcess" ADD CONSTRAINT "ContingencyProcess_businessProcessId_fkey" FOREIGN KEY ("businessProcessId") REFERENCES "BusinessProcess"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContingencyProcessImpact" ADD CONSTRAINT "ContingencyProcessImpact_processId_fkey" FOREIGN KEY ("processId") REFERENCES "ContingencyProcess"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContingencyProcessImpact" ADD CONSTRAINT "ContingencyProcessImpact_biaImpactCategoryId_fkey" FOREIGN KEY ("biaImpactCategoryId") REFERENCES "BIAImpactCategory"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContingencyResource" ADD CONSTRAINT "ContingencyResource_biaId_fkey" FOREIGN KEY ("biaId") REFERENCES "SystemContingencyBIA"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContingencyRecoveryPriority" ADD CONSTRAINT "ContingencyRecoveryPriority_biaId_fkey" FOREIGN KEY ("biaId") REFERENCES "SystemContingencyBIA"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Engagement" ADD CONSTRAINT "Engagement_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Engagement" ADD CONSTRAINT "Engagement_analystId_fkey" FOREIGN KEY ("analystId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EngagementSession" ADD CONSTRAINT "EngagementSession_engagementId_fkey" FOREIGN KEY ("engagementId") REFERENCES "Engagement"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EngagementStakeholder" ADD CONSTRAINT "EngagementStakeholder_engagementId_fkey" FOREIGN KEY ("engagementId") REFERENCES "Engagement"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EngagementEvidenceRequest" ADD CONSTRAINT "EngagementEvidenceRequest_engagementId_fkey" FOREIGN KEY ("engagementId") REFERENCES "Engagement"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Pathway" ADD CONSTRAINT "Pathway_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayAssessmentLink" ADD CONSTRAINT "PathwayAssessmentLink_pathwayId_fkey" FOREIGN KEY ("pathwayId") REFERENCES "Pathway"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayFinding" ADD CONSTRAINT "PathwayFinding_pathwayId_fkey" FOREIGN KEY ("pathwayId") REFERENCES "Pathway"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayFinding" ADD CONSTRAINT "PathwayFinding_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayRisk" ADD CONSTRAINT "PathwayRisk_pathwayId_fkey" FOREIGN KEY ("pathwayId") REFERENCES "Pathway"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayRisk" ADD CONSTRAINT "PathwayRisk_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayStep" ADD CONSTRAINT "PathwayStep_pathwayId_fkey" FOREIGN KEY ("pathwayId") REFERENCES "Pathway"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayStep" ADD CONSTRAINT "PathwayStep_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayStep" ADD CONSTRAINT "PathwayStep_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskFindingLink" ADD CONSTRAINT "RiskFindingLink_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RiskFindingLink" ADD CONSTRAINT "RiskFindingLink_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActionPlanItem" ADD CONSTRAINT "ActionPlanItem_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActionPlanItem" ADD CONSTRAINT "ActionPlanItem_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActionPlanItemFinding" ADD CONSTRAINT "ActionPlanItemFinding_actionPlanItemId_fkey" FOREIGN KEY ("actionPlanItemId") REFERENCES "ActionPlanItem"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActionPlanItemFinding" ADD CONSTRAINT "ActionPlanItemFinding_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayStepMember" ADD CONSTRAINT "PathwayStepMember_stepId_fkey" FOREIGN KEY ("stepId") REFERENCES "PathwayStep"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayStepMember" ADD CONSTRAINT "PathwayStepMember_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PathwayStepMember" ADD CONSTRAINT "PathwayStepMember_riskId_fkey" FOREIGN KEY ("riskId") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompliancePlan" ADD CONSTRAINT "CompliancePlan_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompliancePlan" ADD CONSTRAINT "CompliancePlan_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompliancePlanItem" ADD CONSTRAINT "CompliancePlanItem_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompliancePlanItem" ADD CONSTRAINT "CompliancePlanItem_planId_fkey" FOREIGN KEY ("planId") REFERENCES "CompliancePlan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompliancePlanItem" ADD CONSTRAINT "CompliancePlanItem_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "Person"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ObjectiveLinkedEvidence" ADD CONSTRAINT "_ObjectiveLinkedEvidence_A_fkey" FOREIGN KEY ("A") REFERENCES "Evidence"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ObjectiveLinkedEvidence" ADD CONSTRAINT "_ObjectiveLinkedEvidence_B_fkey" FOREIGN KEY ("B") REFERENCES "Objective"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ObjectiveLinkedRisks" ADD CONSTRAINT "_ObjectiveLinkedRisks_A_fkey" FOREIGN KEY ("A") REFERENCES "Objective"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ObjectiveLinkedRisks" ADD CONSTRAINT "_ObjectiveLinkedRisks_B_fkey" FOREIGN KEY ("B") REFERENCES "Risk"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ObjectiveLinkedControls" ADD CONSTRAINT "_ObjectiveLinkedControls_A_fkey" FOREIGN KEY ("A") REFERENCES "Objective"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ObjectiveLinkedControls" ADD CONSTRAINT "_ObjectiveLinkedControls_B_fkey" FOREIGN KEY ("B") REFERENCES "OrganizationalControl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_FindingAffectedBUs" ADD CONSTRAINT "_FindingAffectedBUs_A_fkey" FOREIGN KEY ("A") REFERENCES "BusinessUnit"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_FindingAffectedBUs" ADD CONSTRAINT "_FindingAffectedBUs_B_fkey" FOREIGN KEY ("B") REFERENCES "Finding"("id") ON DELETE CASCADE ON UPDATE CASCADE;
