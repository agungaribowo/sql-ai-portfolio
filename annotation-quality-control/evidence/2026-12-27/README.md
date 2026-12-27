# Live Label Studio + QC verification — 27 December 2026

Local Label Studio 1.23.2 was started in an isolated directory bound only to the loopback interface. The repository labeling configs were accepted; 100 SQL-evaluation tasks and 300 Indonesian sentiment tasks were imported through the API and exported as JSON. Both datasets retained their original task IDs and data.

The sentiment tasks contained **programmatically generated control annotations**, not human judgments. All 300 survived actual Label Studio export and the existing QC engine returned 300/300 clean source IDs and zero issues.

A separate deliberately corrupted synthetic export produced all seven expected findings; 293/300 source IDs passed. This is software QC validation, not a claim of human annotation accuracy.

![Live Label Studio validation](label-studio-qc-validation.png)

- [Live API validation report](live-validation-report.json)
- [Sanitized actual Label Studio export](label-studio-export-sanitized.json)
- [Original clean-control QC result](live-qc-report.json)
- [Rechecked clean dashboard](verified-qc/dashboard.html) and [JSON](verified-qc/qc.json)
- [Noisy-control dashboard](noisy-control-qc/dashboard.html), [findings CSV](noisy-control-qc/findings.csv)
- [Reproduction runner](run-live-label-studio-validation.py)

To reproduce the API test, copy the SQL response evaluation and annotation QC directories into a new disposable workspace, copy the runner alongside them, then run it with a compatible local Label Studio installation and Python requests. It creates a new isolated lab with generated credentials, disables telemetry for the test process, sends requests only to its loopback server, strips internal user/task metadata from exports, and terminates that test server afterward. Do not use an existing Label Studio data directory. The included export records contain no real user identity or access credentials.
