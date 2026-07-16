-- 0001_init.sql
CREATE TYPE "ShowStatus" AS ENUM ('AVAILABLE','SOLD_OUT','DISCONTINUED','ENDED','UNKNOWN');
CREATE TYPE "VerificationStatus" AS ENUM ('UNVERIFIED','VERIFIED');

CREATE TABLE "Show" (
  "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  "title" text NOT NULL,
  "description" text,
  "scheduledAt" timestamptz,
  "status" "ShowStatus" NOT NULL DEFAULT 'UNKNOWN',
  "source" text,
  "confidence" double precision,
  "verificationStatus" "VerificationStatus" NOT NULL DEFAULT 'UNVERIFIED',
  "createdAt" timestamptz NOT NULL DEFAULT now(),
  "updatedAt" timestamptz NOT NULL DEFAULT now()
);
