# Architecture and security

Browser / React -> Vite API proxy -> Laravel -> MySQL/MariaDB. Laravel calls FastAPI, which uses mock or Claude. Laravel database queue -> worker -> private local PDF storage. Browser receives an expiring signed download URL.

SQL derives PASS only when every expected checklist item exists and passes, with no foreign-template items. AI drafts but cannot override the SQL result. Laravel validates schema, taxonomy, citations, failed-item coverage, severity floor, result agreement and screens remarks. Remarks screening is a warning, not a complete injection defense. QC acceptance revalidates the latest valid suggestion and requires FAIL. Project membership is checked on protected resources.

JWT authentication, project scope and QA-only retry are enforced in Laravel. Database cache locks plus unique user/idempotency-key constraint prevent duplicate report creation. Worker processes batches of 100 rows and writes a streaming PDF. Local files are stored under backend/storage/app/private/reports; signed links expire in 15 minutes. Treat signed URLs as bearer capabilities.

Database queue reservation is 240 seconds; execution lock 180 seconds; configured worker timeout 120 seconds. Native Windows lacks PCNTL hard timeout enforcement. Controlled exception recovery was tested; abrupt termination was not. Production requires supervised workers, HTTPS, secure credentials, backups, monitoring, stronger timeout guarantees and a transactional outbox or equivalent dispatch recovery. Demo Microsoft sign-in is a stub.
