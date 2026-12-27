# Oracle 19c benchmark evidence — 27 December 2026

Actual results from a local Oracle Database 19c Enterprise Edition 19.3 run in a dedicated synthetic-data lab. No production/customer data is involved.

- 50,000 customers, 10,000 products, 1,000,000 orders, 3,000,000 order items, 1,000,000 payments.
- Ten query pairs; all returned equal result sets (bidirectional MINUS) and equal result row counts.
- PL/SQL bulk summary: 1,000,000 rows, zero differences against direct aggregation.
- Example: customer history changed from a full table scan (estimated cost 1220) to batched rowid access via an index range scan (estimated cost 23). Both returned 20 IDs.
- Day range: median 127 ms → 15 ms, despite both estimated plans using a table scan.
- Payment day: median 156 ms → 39 ms.
- Region count: 27 ms → 29 ms, a small regression in this run. Six indexed cases recorded 0.000 ms at the available timer precision; no infinite speedup is implied.

![Measured benchmark summary](benchmark-summary.png)

## Before/after execution plans

Each image faithfully renders the real SQL*Plus output; these are evidence images, not screenshots of a simulated SQL Developer interface. The source transcript includes all output, plan hashes, predicates, estimated costs and row-equivalence checks.

![Customer history: full scan to index range scan](plan-customer-history.png)

| Case | Evidence |
|---|---|
| Day range | [Plan image](plan-day-range.png) |
| Month range | [Plan image](plan-month-range.png) |
| Customer history | [Plan image](plan-customer-history.png) |
| Status and date | [Plan image](plan-status-and-date.png) |
| Item lookup | [Plan image](plan-item-lookup.png) |
| Product lookup | [Plan image](plan-product-lookup.png) |
| Paid exists | [Plan image](plan-paid-exists.png) |
| Region count | [Plan image](plan-region-count.png) |
| Category sales | [Plan image](plan-category-sales.png) |
| Payment day | [Plan image](plan-payment-day.png) |

## Source material and reproducibility

- [Original SQL*Plus benchmark transcript](oracle-benchmark-transcript.txt)
- [Dataset expansion and smoke check transcript](load-transcript.txt)
- [Measured results CSV](benchmark-results.csv)
- [Browsable evidence report](evidence-report.html)
- [SQL*Plus session template](benchmark-session-template.sql) (contains a credential placeholder; only use in a new isolated lab)
- [Evidence rendering script](render_evidence.py) (Python + Pillow; converts the actual transcript into images)

Method: Oracle SQL*Plus session, five warmed executions per statement, server-side SYSTIMESTAMP elapsed time around full result collection into PL/SQL collections; median reported. Baseline precedes secondary index creation, then schema statistics are refreshed and rewritten queries run. No cache flush, no concurrency workload, and no claim of client-fetch timing in this recorded run. EXPLAIN PLAN / DBMS_XPLAN.DISPLAY are optimizer estimates rather than cursor row-source measurements. Index build timings are visible in the raw transcript; ongoing write overhead and additional workload benchmarking remain future work.
