# Validation record

## Verified in the development environment
- 100 of 100 SQL reference queries matched independently calculated expected rows under SQLite.
- 300 distinct Indonesian text samples, balanced across three generated labels.
- Clean control: 300/300 source IDs passed automated checks.
- Injected-error control: 293/300 source IDs passed; all seven deliberate faults detected.
- Two Label Studio XML files parsed successfully.
- All 10 tuning-query rewrite pairs returned the same rows on a small SQLite mirror fixture using a limited DATE/TRUNC/TO_CHAR translation; this is a semantic smoke test, not an Oracle benchmark.
- Six automated unit test methods passed; Python source compiled.

## Verified in Oracle 19c (27 December 2026)
- Full synthetic dataset loaded: 50,000 customers, 10,000 products, 1,000,000 orders, 3,000,000 order items and 1,000,000 payments.
- All 10 query pairs had zero set differences in the native Oracle run; returned row counts matched.
- PL/SQL bulk summary: 1,000,000 rows; bidirectional reconciliation returned zero differences.
- [Evidence report, actual SQL*Plus transcripts and before/after plans](oracle-sql-performance-tuning/evidence/2026-12-27/). The run includes one slight regression and six optimized values below timer resolution, with no unsupported speedup claims.

## Verified SQL response evaluation and live Label Studio (27 December 2026)
- [Oracle reference verification](sql-response-evaluation/evidence/2026-12-27/): all 100 queries executed in a separate synthetic Oracle 19c schema; 720 result rows matched exactly.
- [Live Label Studio validation](annotation-quality-control/evidence/2026-12-27/): 100 SQL evaluation tasks and 300 sentiment tasks imported and exported successfully with matching IDs; the SQL tasks have no model judgments.
- Live sanitized export of 300 generated sentiment annotations passed the QC engine without any issues. The separate injected-error control still detects seven deliberate defects.

## Beyond the demonstrated scope
- Actual cursor row-source statistics and a concurrent/write-heavy workload (beyond this isolated benchmark).
- Evaluate real, independently generated candidate responses using a safe test connection; no AI-model comparison is claimed.
- Human labeling, independent adjudication, and annotator agreement metrics were not part of the synthetic QC control.

The SQL tuning case now has verified Oracle evidence; real AI model-comparison results and human annotation accreditation are not claimed.
