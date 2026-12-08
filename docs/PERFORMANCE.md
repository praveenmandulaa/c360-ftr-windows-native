# Native performance benchmark

Candidate-provided console output, 8 December 2026. Isolated database c360_n2_ebbfe9f47b31; synthetic week 2027-W02.

| Metric | Observed |
|---|---|
| Result | PASS |
| Projects / inspections | 40 / 5,000 |
| Worker execution | 1.599 s |
| Worker process duration | 2.029 s |
| PHP peak allocator memory | 33,554,432 bytes (32 MiB) |
| PDF size | 761,668 bytes |
| Concurrent responses | 200 and 202; one report and queue row |
| Controlled recovery | Success on attempt 4 |
| Hard crash tested | No |

Reproduce using the separate Phase N2 package. Extract outside the application, start MySQL and run:
```powershell
powershell -ExecutionPolicy Bypass -File .\run-n2.ps1 -Root "E:\Projects\c360-native" -PhpDir "E:\xampp\php"
```
Requires installed dependencies, free ports 8180/8181 and database CREATE/DROP privileges. Creates isolated database and backend copy; normal cleanup removes them. -KeepDb retains only the benchmark database. Evidence: results.json, benchmark.pdf, mysql-plans.json and logs. The supplied run retained its database. Do not delete c360_native.

Existing indexes and ANALYZE TABLE / EXPLAIN diagnostics are included in N2. Execution plans were not supplied for review; no new index is recommended without evidence. PHP allocator peak is not process RSS. One local run is not a production SLA or controlled MySQL versus SQL Server comparison. Raw evidence files are not included in this documentation package.
