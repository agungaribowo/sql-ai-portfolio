"""Validate task coverage, duplicates, label cardinality, source integrity and gold consistency."""
import argparse, csv, json
from collections import Counter
from pathlib import Path
from html import escape
ROOT=Path(__file__).parent
LABELS={"positive","negative","neutral"}
def validate(tasks,gold,export):
    source={t["data"]["sample_id"]:t["data"]["text"] for t in tasks}
    if len(source)!=len(tasks) or set(gold)!=set(source): raise ValueError("Invalid reference dataset")
    seen=Counter(); findings=[]
    def issue(id,code): findings.append({"sample_id":id,"code":code})
    for t in export:
        if not isinstance(t,dict) or not isinstance(t.get("data"),dict):
            issue("<unknown>","malformed_task"); continue
        id=t["data"].get("sample_id")
        if not isinstance(id,str):
            issue("<unknown>","missing_id"); continue
        seen[id]+=1
        if seen[id]>1: issue(id,"duplicate_task")
        if id not in source: issue(id,"unexpected_id"); continue
        if t["data"].get("text")!=source[id]: issue(id,"text_mismatch")
        anns=t.get("annotations",[])
        if not isinstance(anns,list): issue(id,"malformed_annotation"); continue
        valid_anns=[a for a in anns if isinstance(a,dict) and not a.get("was_cancelled",False)]
        if len(valid_anns)!=1: issue(id,"annotation_count"); continue
        results=valid_anns[0].get("result",[])
        if not isinstance(results,list): issue(id,"malformed_annotation"); continue
        matches=[r for r in results if isinstance(r,dict) and r.get("from_name")=="sentiment" and r.get("to_name")=="text" and r.get("type")=="choices"]
        if len(matches)!=1: issue(id,"missing_or_duplicate_label_field"); continue
        val=matches[0].get("value")
        choices=val.get("choices") if isinstance(val,dict) else None
        if not isinstance(choices,list) or len(choices)!=1: issue(id,"label_cardinality"); continue
        label=choices[0]
        if not isinstance(label,str) or label not in LABELS: issue(id,"invalid_label"); continue
        if label!=gold[id]: issue(id,"gold_mismatch")
    for id in sorted(set(source)-set(seen)): issue(id,"missing_task")
    bad={f["sample_id"] for f in findings}&set(source)
    return {"source_count":len(source),"export_count":len(export),"unique_source_ids_seen":len(set(seen)&set(source)),
            "clean_source_ids":len(source)-len(bad),"clean_source_rate":(len(source)-len(bad))/len(source),
            "issue_counts":dict(Counter(f["code"] for f in findings)),"findings":findings}
def html_report(report):
    labels=report["issue_counts"]
    bars="".join(f"<li><span>{escape(k)}</span> <b>{v}</b> <meter min='0' max='{max(labels.values(),default=1)}' value='{v}'></meter></li>" for k,v in sorted(labels.items()))
    rows="".join(f"<tr><td>{escape(x['sample_id'])}</td><td>{escape(x['code'])}</td></tr>" for x in report["findings"])
    return f"""<!doctype html><html lang="en"><meta charset="utf-8"><title>Annotation QC · portfolio</title><style>body{{font:16px system-ui;background:#f1f5f9;color:#172b45;max-width:900px;margin:3rem auto;padding:1rem}}h1{{font-size:2.1rem}}section{{background:white;padding:1.3rem;border-radius:14px;margin:1rem 0}}.metric{{font-size:2rem;font-weight:700;color:#0f766e}}li{{padding:8px;display:flex;gap:16px;align-items:center}}li span{{min-width:220px}}meter{{width:35%}}table{{width:100%;border-collapse:collapse}}td,th{{text-align:left;border-bottom:1px solid #dce5ee;padding:10px}}</style><h1>Annotation Quality Control</h1><p>Synthetic Indonesian sentiment demo · deliberately injected failures</p><section><div class="metric">{report['clean_source_ids']}/{report['source_count']} clean IDs ({report['clean_source_rate']:.1%})</div><p>Export records: {report['export_count']} · unique source IDs observed: {report['unique_source_ids_seen']}</p></section><section><h2>Detected issues</h2><ul>{bars}</ul></section><section><h2>Audit findings</h2><table><tr><th>Sample</th><th>Issue</th></tr>{rows}</table></section><p>Clean rate is the share of reference IDs without detected issues, not annotator accuracy.</p></html>"""
def main():
    ap=argparse.ArgumentParser(); ap.add_argument("--export",type=Path,default=ROOT/"noisy_export.json"); ap.add_argument("--output",type=Path,default=ROOT/"reports")
    args=ap.parse_args(); args.output.mkdir(exist_ok=True,parents=True)
    read=lambda p:json.loads(p.read_text(encoding="utf-8"))
    report=validate(read(ROOT/"tasks.json"),read(ROOT/"gold.json"),read(args.export))
    (args.output/"qc.json").write_text(json.dumps(report,indent=2))
    (args.output/"dashboard.html").write_text(html_report(report))
    with (args.output/"findings.csv").open("w",newline="") as f:
        w=csv.DictWriter(f,fieldnames=["sample_id","code"]); w.writeheader(); w.writerows(report["findings"])
    print(json.dumps({k:v for k,v in report.items() if k!="findings"},indent=2))
if __name__=="__main__": main()
