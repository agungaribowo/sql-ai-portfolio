# Agung Aribowo | SQL & AI Evaluation Portfolio

**Oracle PL/SQL · SQL reporting & tuning · ETL · AI response evaluation**

Three reproducible, independent case studies focused on Oracle SQL engineering, AI-generated SQL evaluation and annotation quality control. All data is synthetic; no employer or client information is included. The repository is an AI-assisted portfolio prototype for review and hands-on validation, not a claim of client project delivery or professional AI annotation experience.

| Project | Deliverables | Verification |
|---|---|---|
| [PF-001 Oracle tuning](pf-001-oracle-tuning/) | Retail schema, scalable synthetic generator, 10 before/after query cases, PL/SQL bulk processing, benchmark runner and plans | 10 rewrites matched on a portable test fixture; Oracle performance pending |
| [PF-002 SQL evaluation](pf-002-sql-evaluation/) | 100 SQL tasks, reference queries, expected results, rubric, Label Studio import and scorer | Reference fixtures tested with SQLite-compatible SQL; Oracle runtime pending |
| [PF-003 Annotation QC](pf-003-annotation-qc/) | 300 Indonesian sentiment tasks, labeling guidelines, Label Studio config, QC script and reports | Synthetic export and deliberately injected errors tested locally |

## Reproduce the portable checks

Python 3.10+; no external services required:

```bash
python pf-002-sql-evaluation/build.py
python pf-003-annotation-qc/build.py
python pf-003-annotation-qc/qc.py
python -m unittest discover -s tests -v
```

For Oracle, use a fresh disposable schema and follow PF-001's README. Run benchmarks on your own machine and record the actual environment, execution plans, and timings before presenting performance claims. No account credentials, personal data or paid API calls are required by the portable checks.

[Validation record and remaining verification](VALIDATION.md).
