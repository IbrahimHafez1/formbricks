-- Functional index on LOWER("email") so case-insensitive User.email lookups
-- (such as `where: { email: { equals: email, mode: "insensitive" } }` in
-- `twoFactorBackfillAfterHandler`) use an Index Scan instead of a sequential scan.
--
-- Built concurrently outside a transaction so User writes never wait for it.
SET lock_timeout = 0;

CREATE INDEX CONCURRENTLY IF NOT EXISTS "User_email_lower_idx" ON "User" (LOWER("email"));

RESET lock_timeout;
