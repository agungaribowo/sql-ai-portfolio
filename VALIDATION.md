# Validation record

## Verified in the development environment
- 100 of 100 SQL reference queries matched independently calculated expected rows under SQLite.
- 300 distinct Indonesian text samples, balanced across three generated labels.
- Clean control: 300/300 source IDs passed automated checks.
- Injected-error control: 293/300 source IDs passed; all seven deliberate faults detected.
- Two Label Studio XML files parsed successfully.
- All 10 tuning-query rewrite pairs returned the same rows on a small SQLite mirror fixture using a limited DATE/TRUNC/TO_CHAR translation; this is a semantic smoke test, not an Oracle benchmark.
- Six automated unit test methods passed; Python source compiled.

## Pending hands-on verification
- Oracle version, schema privileges and space; run 10,000-order smoke load first, then full million-order load only if practical.
- Execute the Oracle tuning suite and verify identical output across all 10 pairs. Inspect actual cursor plans if permitted, account for caching and index build costs, and report regressions as well as improvements.
- Run the PL/SQL procedure and compare every summary row to direct aggregation.
- Load the separate Oracle evaluation fixture, check all 100 expected results on Oracle, then evaluate real candidate responses using a safe test connection.
- Import the two synthetic task sets into Label Studio, inspect interfaces and export a small human-reviewed sample. Measure real annotator agreement only with independent labels.

No verified Oracle performance metric, model-comparison result or human annotation accreditation is claimed yet.
