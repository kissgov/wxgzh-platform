-- CreateTable
CREATE TABLE "AigcArticle" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "authorizerId" TEXT,
    "topic" TEXT NOT NULL,
    "style" TEXT,
    "outline" JSONB NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'drafting',
    "draftMediaId" TEXT,
    "scheduledAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AigcArticle_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AigcArticleSection" (
    "id" TEXT NOT NULL,
    "articleId" TEXT NOT NULL,
    "order" INTEGER NOT NULL,
    "type" TEXT NOT NULL,
    "content" TEXT,
    "imageUrl" TEXT,
    "prompt" TEXT NOT NULL,
    "tokensIn" INTEGER,
    "tokensOut" INTEGER,

    CONSTRAINT "AigcArticleSection_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AigcUsageLog" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "articleId" TEXT,
    "action" TEXT NOT NULL,
    "provider" TEXT NOT NULL,
    "tokensIn" INTEGER,
    "tokensOut" INTEGER,
    "imageCount" INTEGER,
    "costCny" DECIMAL(10,4) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AigcUsageLog_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "AigcArticle_tenantId_status_idx" ON "AigcArticle"("tenantId", "status");

-- CreateIndex
CREATE INDEX "AigcArticle_tenantId_createdAt_idx" ON "AigcArticle"("tenantId", "createdAt");

-- CreateIndex
CREATE INDEX "AigcArticleSection_articleId_idx" ON "AigcArticleSection"("articleId");

-- CreateIndex
CREATE UNIQUE INDEX "AigcArticleSection_articleId_order_key" ON "AigcArticleSection"("articleId", "order");

-- CreateIndex
CREATE INDEX "AigcUsageLog_tenantId_createdAt_idx" ON "AigcUsageLog"("tenantId", "createdAt");

-- CreateIndex
CREATE INDEX "AigcUsageLog_articleId_idx" ON "AigcUsageLog"("articleId");

-- AddForeignKey
ALTER TABLE "AigcArticleSection" ADD CONSTRAINT "AigcArticleSection_articleId_fkey" FOREIGN KEY ("articleId") REFERENCES "AigcArticle"("id") ON DELETE CASCADE ON UPDATE CASCADE;