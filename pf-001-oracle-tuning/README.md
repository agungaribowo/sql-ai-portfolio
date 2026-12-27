# PF-001 | Oracle SQL & PL/SQL Performance Tuning

**Business scenario:** retail transaction reporting on orders, item lines and payments. This exercise tests whether sargable predicates, semijoins and indexing improve query performance while preserving result sets.

## Setup and experiment

Use a new disposable Oracle schema, with table/procedure creation privileges and quota. Do not use a production schema. Scripts use established Oracle syntax; exact version compatibility must be validated.

From SQL*Plus or SQLcl in this folder:

```sql
@schema.sql
@seed.sql 10000
@bulk_totals.sql
EXEC pf_refresh_totals;
SELECT COUNT(*) FROM pf_order_totals;
@verify_bulk.sql
COMMIT;
```

For the full load, create a fresh schema and use `@seed.sql 1000000` (50k customers, 10k products, 1m orders, 3m items, 1m payments). Check space and run the smoke scale first. The deterministic fixture has one payment per order; this case does not model split payments.

Install `python -m pip install oracledb`. Set environment variables ORACLE_USER and ORACLE_DSN (for example localhost:1521/XEPDB1). Run `python benchmark.py --confirm-lab` and enter the password only at the prompt. Older database versions may need Oracle Client thick mode; check driver compatibility first.

The runner warms each query once, fetches full results and checks multiset equivalence, records median wall time over five executions, records prospective DBMS_XPLAN plans, creates secondary indexes, gathers stats, and repeats with rewritten queries. It refuses an already-indexed baseline. Execution plans here are optimizer estimates, not actual cursor row-source statistics. There is no cache flush; measurements are illustrative and include client fetch. Index build/write costs and workload regressions need separate testing.

Current status: all ten rewrites returned equivalent rows on a small SQLite mirror with limited Oracle date/function translation. Oracle has not been run in this environment. No speedups or benchmark numbers are claimed. Save actual environment.json, benchmark.csv and per-case plans after the local run and explain any regressions. Review row counts and compare the bulk summary to direct aggregation before sharing.
