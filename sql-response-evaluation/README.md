# AI Oracle SQL Evaluation Benchmark

The flagship case study bridges database expertise and AI response evaluation. Ten query families with ten parameterized variants yield 100 distinct SQL tasks, ranging from basic filters to split-payment reconciliation and analytic windows.

## Verified Oracle and Label Studio run

The 100 reference queries matched independently calculated expected results in Oracle 19c. The task set also completed a live import/export round trip in Label Studio 1.23.2 (100/100 task IDs and data match; no real model judgments).

![Oracle reference verification](evidence/2026-12-27/oracle-reference-verification.png)

[View the raw Oracle output, actual results, evaluation report and Label Studio export](evidence/2026-12-27/).

## Run
```bash
python build.py
python score.py candidate_results.json --output evaluation_report.json
```
Each candidate record must contain `{"id":"SQL-001","rows":[[1],[2]]}` (illustrative format only). Accuracy is exact ordered result equality; missing and invalid submissions count against coverage and accuracy. Row order is tested when prescribed. The result scorer does not execute arbitrary model SQL.

To validate on Oracle, load `oracle_fixture.sql` in a disposable dedicated schema and execute each reference query from benchmark.json. The fixture uses integer cents and numbered months to avoid dialect-specific date and floating point inconsistencies. Portable reference SQL was tested under SQLite, with independent Python calculations. All 100 reference queries were subsequently executed on Oracle 19c, with 720 result rows and zero mismatches. Real model comparison is pending. The task set measures a controlled regression suite, not broad model ability.

## Human evaluation rubric
- **Correct:** syntactically valid Oracle SQL, exact requested columns and rows, correct NULL/duplicates/order semantics.
- **Partially correct:** useful approach but a material omission or a fixable semantic issue.
- **Incorrect:** materially wrong output, unsafe operation, unsupported syntax or fails the spec.
- **Cannot execute:** environment dependency prevents trustworthy judgment; record reason separately.
- Record error type (join, filter, aggregation, order, dialect, other) and concise evidence-based feedback; efficiency suggestions are separate from correctness and require actual Oracle plans.

Import label_studio_tasks.json and use label_studio.xml. Replace placeholders with actual model candidates before annotation. No model runs or human judgments are claimed. Use an isolated read-only test connection for executing inspected SELECT queries; never run arbitrary model DDL/DML or credentials. For pairwise comparison, rate independently using the rubric and compare correctness first, then clarity and evidenced efficiency; ties are allowed.

## Evaluator smoke demonstration
[demo_candidate_results.json](demo_candidate_results.json) contains deliberately perturbed reference rows (not model responses). [demo_evaluation_report.json](demo_evaluation_report.json) demonstrates the scorer's error categories with two missing responses and deliberate result/order mismatches. This checks the scoring pipeline only; it does not measure AI-model performance.

### Automated Oracle verification
After importing `@oracle_fixture.sql` in SQL*Plus (fresh lab schema), set ORACLE_USER and ORACLE_DSN, install python-oracledb, then run `python oracle_verify.py --confirm-lab`. It checks all 100 reference queries and writes a JSON report, with no stored passwords or raw connection details. A nonzero exit signals a mismatch or execution error.
