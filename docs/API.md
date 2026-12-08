# API reference

Base URL: http://127.0.0.1:8000/api. Send Accept: application/json and Authorization: Bearer <token> except login. JSON writes use Content-Type: application/json.

| Method and path | Purpose |
|---|---|
| POST /auth/login | employee_id, password; JWT and user profile |
| GET /auth/me | Current profile |
| GET /ftr/inspections | week, project, page, per_page |
| GET /ftr/inspections/{id} | Inspection reference and checklist |
| POST /ftr/inspections/{id}/draft | Diagnostic draft |
| POST /ftr/inspections/{id}/triage | Draft, validation checks, trace and suggestion ID |
| POST /ftr/inspections/{id}/ncr | QC acceptance; suggestionId recommended |
| POST /ftr/reports | week, project; Idempotency-Key required; 202 new / 200 existing |
| GET /ftr/reports | Authorized history |
| GET /ftr/reports/{jobId} | Status, progress, attempts and signed URL |
| POST /ftr/reports/{jobId}/retry | QA-only retry of authorized failed job |
| GET /ftr/ai-usage | UTC execution week and authorized usage |

Typical errors: 401 missing/invalid authentication, 403 forbidden, 404 missing, 409 conflict, 422 invalid input. Rate limits apply. Report statuses: queued, running, done, failed.
