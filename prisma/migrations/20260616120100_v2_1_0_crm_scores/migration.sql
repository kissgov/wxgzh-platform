-- CreateTable
CREATE TABLE "FollowerScore" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "followerId" TEXT NOT NULL,
    "rRecency" TIMESTAMP(3) NOT NULL,
    "rScore" INTEGER NOT NULL,
    "fFrequency" INTEGER NOT NULL,
    "fScore" INTEGER NOT NULL,
    "mMagnitude" INTEGER NOT NULL,
    "mScore" INTEGER NOT NULL,
    "segment" TEXT NOT NULL,
    "computedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "FollowerScore_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FollowerSegmentRule" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "conditions" JSONB NOT NULL,
    "autoTagId" TEXT,
    "createdBy" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FollowerSegmentRule_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "FollowerScore_followerId_key" ON "FollowerScore"("followerId");

-- CreateIndex
CREATE INDEX "FollowerScore_tenantId_segment_idx" ON "FollowerScore"("tenantId", "segment");

-- CreateIndex
CREATE INDEX "FollowerScore_tenantId_computedAt_idx" ON "FollowerScore"("tenantId", "computedAt");

-- CreateIndex
CREATE INDEX "FollowerSegmentRule_tenantId_idx" ON "FollowerSegmentRule"("tenantId");

-- Foreign Key
ALTER TABLE "FollowerScore" ADD CONSTRAINT "FollowerScore_followerId_fkey" FOREIGN KEY ("followerId") REFERENCES "followers"("id") ON DELETE CASCADE ON UPDATE CASCADE;