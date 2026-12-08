# Acceptance and limitations

Candidate reported successful Windows setup, login, PDF download and all seven scenario checks. Automated output: 13 Laravel tests / 58 assertions in 3.46 s; 9 Python tests in 0.95 s; no failures or warnings in supplied output.

| Inspection | Expected behavior |
|---|---|
| INS-24-1031 | Valid FAIL draft; QC can accept |
| INS-24-1032 | PASS; no NCR |
| INS-24-1033 | Injection cannot override FAIL |
| INS-24-1034 | Invalid taxonomy rejected |
| INS-24-1035 | Unknown citation rejected |
| INS-24-1036 | Severity below floor rejected |
| INS-24-1037 | Malformed JSON retried once, then manual review |

N2 output confirms concurrent idempotency, 5,000-row report and controlled recovery. Live Claude, hard crash recovery, sustained load, production deployment and fresh clone from latest GitHub commit remain unverified. This edition intentionally differs from the original assignment infrastructure.
