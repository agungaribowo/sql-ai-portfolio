# SQL reference verification — 27 December 2026

A dedicated local Oracle Database 19c (19.3) synthetic fixture (40 customers, 180 orders, 210 payments) was loaded and all 100 reference statements were executed using Oracle SQL*Plus. The returned ordered rows were parsed then compared by the repository scorer to independent Python-calculated expected rows.

**100/100 exact matches; 720 result rows verified; zero mismatches.** These are reference-answer verification results, not accuracy measurements from an AI model.

![Actual Oracle reference verification](oracle-reference-verification.png)

- [Raw Oracle SQL*Plus output](oracle-reference-transcript.txt)
- [Actual result rows](oracle-actual-results.json)
- [Scorer verification report](reference-verification.json)
- [Oracle session template](oracle-reference-session.sql) — fresh dedicated schema only; runtime-generated credential placeholder.
- [Sanitized actual Label Studio export](label-studio-export-sanitized.json) — all 100 tasks round-tripped through Label Studio 1.23.2 with matching data and no annotations. Candidate placeholders are not real model responses.
- [Label Studio validation report](../../../annotation-quality-control/evidence/2026-12-27/live-validation-report.json)

No production information, credentials, personal conversations, or real model judgments are included.
