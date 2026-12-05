-- Additive index on TagsOnResponses("tagId") so queries filtering solely by tagId
-- (such as mergeTags updateMany and cascading Tag deletes) can use an Index Scan
-- instead of a sequential scan.
--
-- Built concurrently outside a transaction so writes to TagsOnResponses never wait for it.
SET lock_timeout = 0;

CREATE INDEX CONCURRENTLY IF NOT EXISTS "TagsOnResponses_tagId_idx" ON "TagsOnResponses"("tagId");

RESET lock_timeout;
