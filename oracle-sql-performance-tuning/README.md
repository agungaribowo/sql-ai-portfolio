# Oracle SQL & PL/SQL Performance Tuning

**Business scenario:** retail transaction reporting on orders, item lines and payments. This exercise tests whether sargable predicates, semijoins and indexing improve query performance while preserving result sets.

## Verified Oracle 19c run

Executed on 27 December 2026 with 1 million orders and 3 million item rows. All ten query pairs returned equivalent results; the PL/SQL summary matched direct aggregation for all one million orders. The customer-history case changed from a full table scan (estimated cost 1220) to indexed rowid access (cost 23). One case regressed slightly; results below timer resolution are not treated as zero execution time.

![Benchmark evidence](evidence/2026-12-27/benchmark-summary.png)

[View the original Oracle transcript, all ten before/after plan images and detailed methodology](evidence/2026-12-27/).

## Setup and experiment

Use a new disposable Oracle schema, with table/procedure creation privileges and quota. Do not use a production schema. Scripts use established Oracle syntax; exact version compatibility must be validated.

From SQL*Plus or SQLcl in this folder:

```sql
@schema.sql
@seed.sql 10000
@bulk_totals.sql
EXEC retail_refresh_totals;
SELECT COUNT(*) FROM retail_order_totals;
@verify_bulk.sql
COMMIT;
```

For the full load, create a fresh schema and use `@seed.sql 1000000` (50k customers, 10k products, 1m orders, 3m items, 1m payments). Check space and run the smoke scale first. The deterministic fixture has one payment per order; this case does not model split payments.

Install `python -m pip install oracledb`. Set environment variables ORACLE_USER and ORACLE_DSN (for example localhost:1521/XEPDB1). Run `python benchmark.py --confirm-lab` and enter the password only at the prompt. Older database versions may need Oracle Client thick mode; check driver compatibility first.

The runner warms each query once, fetches full results and checks multiset equivalence, records median wall time over five executions, records prospective DBMS_XPLAN plans, creates secondary indexes, gathers stats, and repeats with rewritten queries. It refuses an already-indexed baseline. Execution plans here are optimizer estimates, not actual cursor row-source statistics. There is no cache flush; measurements are illustrative and include client fetch. Index build/write costs and workload regressions need separate testing.

Current status: the ten rewrites passed the portable semantic smoke test and the actual Oracle 19c run. The evidence directory records the native SQL*Plus baseline/optimized benchmark (server-side elapsed median), distinct from the optional Python client-timing runner described above. The recorded plans are estimates; actual row-source stats and concurrent write workload testing remain future work.
