"""Verify every reference query in an explicitly selected disposable Oracle lab."""
import argparse, getpass, json, os
from pathlib import Path

def verify(cursor,tasks):
    report=[]
    for t in tasks:
        try:
            cursor.execute(t["reference_sql"])
            rows=[list(r) for r in cursor.fetchall()]
            report.append({"id":t["id"],"status":"correct" if rows==t["expected_rows"] else "mismatch",
                           "expected_rows":len(t["expected_rows"]),"actual_rows":len(rows)})
        except Exception as exc:
            # Error text can contain sensitive environment details, so preserve type/code only.
            code=getattr(exc.args[0],"code",None) if exc.args else None
            report.append({"id":t["id"],"status":"execution_error","error_type":type(exc).__name__,"oracle_error_code":code})
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--confirm-lab",action="store_true",required=True)
    parser.add_argument("--output",type=Path,default=Path("oracle_reference_report.json"))
    args=parser.parse_args()
    import oracledb
    tasks=json.loads((Path(__file__).parent/"benchmark.json").read_text())
    with oracledb.connect(user=os.environ["ORACLE_USER"],password=getpass.getpass("Oracle lab password: "),dsn=os.environ["ORACLE_DSN"]) as connection:
        with connection.cursor() as cursor:
            reports=verify(cursor,tasks)
        summary={"database_version":connection.version,"total":len(tasks),"correct":sum(r["status"]=="correct" for r in reports),"results":reports}
    args.output.write_text(json.dumps(summary,indent=2))
    print(f"Verified {summary['correct']}/{summary['total']} Oracle reference results. Report: {args.output}")
    if summary["correct"]!=summary["total"]: raise SystemExit(1)
if __name__=="__main__": main()
