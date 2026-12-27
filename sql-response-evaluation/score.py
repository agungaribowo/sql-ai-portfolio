"""Score pre-reviewed candidate result rows, not untrusted candidate SQL."""
import json, argparse
from pathlib import Path
from collections import Counter
def score(tasks, submissions):
    expected={t["id"]:t for t in tasks}
    if len({x["id"] for x in submissions})!=len(submissions): raise ValueError("Duplicate candidate IDs")
    unknown=set(x["id"] for x in submissions)-set(expected)
    if unknown: raise ValueError(f"Unknown IDs: {unknown}")
    provided={x["id"]:x for x in submissions}
    results=[]
    for id,t in expected.items():
        s=provided.get(id)
        if s is None: status="missing"
        elif not isinstance(s.get("rows"),list): status="invalid_output"
        elif s["rows"]==t["expected_rows"]: status="correct"
        elif Counter(map(lambda row: json.dumps(row,sort_keys=True),s["rows"]))==Counter(map(lambda row: json.dumps(row,sort_keys=True),t["expected_rows"])): status="ordering_error"
        else: status="result_mismatch"
        results.append({"id":id,"family":t["family"],"status":status})
    return {"total":len(results),"status_counts":dict(Counter(r["status"] for r in results)),"accuracy_all_tasks":sum(r["status"]=="correct" for r in results)/len(results),"results":results}
def main():
    p=argparse.ArgumentParser(); p.add_argument("submission",type=Path); p.add_argument("--output",type=Path,default=Path("evaluation_report.json"))
    a=p.parse_args(); tasks=json.loads((Path(__file__).parent/"benchmark.json").read_text())
    a.output.write_text(json.dumps(score(tasks,json.loads(a.submission.read_text())),indent=2))
if __name__=="__main__": main()
