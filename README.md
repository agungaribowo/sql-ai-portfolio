# Agung Aribowo | SQL & AI Evaluation Portfolio

**Oracle PL/SQL · SQL reporting & tuning · ETL · AI response evaluation**

Three reproducible, independent case studies focused on Oracle SQL engineering, AI-generated SQL evaluation and annotation quality control. All data is synthetic; no employer or client information is included. These AI-assisted portfolio case studies include verified local Oracle and Label Studio evidence; they do not claim client project delivery or professional AI annotation experience.

| Project | Deliverables | Verification |
|---|---|---|
| [Oracle SQL & PL/SQL Performance Tuning](oracle-sql-performance-tuning/) | Retail schema, scalable synthetic generator, 10 before/after query cases, PL/SQL bulk processing, benchmark runner and plans | [Verified Oracle 19c benchmark](oracle-sql-performance-tuning/evidence/2026-12-27/): 1m orders, 10/10 equivalent query pairs, 1m PL/SQL summary rows verified |
| [SQL Response Evaluation Benchmark](sql-response-evaluation/) | 100 SQL tasks, reference queries, expected results, rubric, Label Studio import and scorer | [100/100 Oracle reference queries verified; 720 rows matched](sql-response-evaluation/evidence/2026-12-27/); 100 Label Studio tasks round-tripped |
| [Annotation Quality Control](annotation-quality-control/) | 300 Indonesian sentiment tasks, labeling guidelines, Label Studio config, QC script and reports | [300/300 actual Label Studio export controls passed; seven seeded faults detected](annotation-quality-control/evidence/2026-12-27/) |

## Reproduce the portable checks

Python 3.10+; no external services required:

```bash
python sql-response-evaluation/build.py
python annotation-quality-control/build.py
python annotation-quality-control/qc.py
python -m unittest discover -s tests -v
```

For Oracle, use a fresh disposable schema and follow the Oracle tuning project README. Run benchmarks on your own machine and record the actual environment, execution plans, and timings before presenting performance claims. No account credentials, personal data or paid API calls are required by the portable checks.

[Validation record and remaining verification](VALIDATION.md).
