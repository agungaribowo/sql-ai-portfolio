import json,os,sys,subprocess,time,socket,secrets
from pathlib import Path
import requests
import importlib.metadata
ROOT=Path(__file__).parent
for name in ["sql-response-evaluation","annotation-quality-control"]:
    subprocess.run([sys.executable,str(ROOT/name/"build.py")],check=True)
with socket.socket() as sock:
    sock.bind(("127.0.0.1",0)); port=sock.getsockname()[1]
db=ROOT/"isolated-ls-data"
if db.exists(): raise SystemExit("Isolated data already exists; refusing overwrite")
token=secrets.token_hex(20); password=secrets.token_urlsafe(24)
env=os.environ.copy(); env.update({"LABEL_STUDIO_BASE_DATA_DIR":str(db),"LABEL_STUDIO_USERNAME":"portfolio-test@example.invalid","LABEL_STUDIO_PASSWORD":password,"LABEL_STUDIO_USER_TOKEN":token,"LABEL_STUDIO_SENTRY_DSN":"","LABEL_STUDIO_FRONTEND_SENTRY_DSN":"","LABEL_STUDIO_DISABLE_ANALYTICS":"true","LABEL_STUDIO_COLLECT_ANALYTICS":"false","LABEL_STUDIO_LOCAL_FILES_SERVING_ENABLED":"false","PYTHONUNBUFFERED":"1"})
base=f"http://127.0.0.1:{port}"
sess=requests.Session(); sess.trust_env=False; sess.headers.update({"Authorization":"Token "+token})
log_path=ROOT/"server-startup.log"
log=log_path.open("w",encoding="utf-8")
proc=subprocess.Popen([sys.executable,"-c","from label_studio.server import main; main()","start","--internal-host","127.0.0.1","--port",str(port),"--no-browser","--enable-legacy-api-token"],env=env,stdout=log,stderr=subprocess.STDOUT,creationflags=getattr(subprocess,"CREATE_NO_WINDOW",0))
report={"label_studio_version":importlib.metadata.version("label-studio"),"mode":"isolated loopback instance","project_checks":[]}
def api(method,path,**kwargs):
    r=sess.request(method,base+path,timeout=60,**kwargs)
    if not r.ok:
        msg=r.text[:1200].replace(token,"<redacted>").replace(password,"<redacted>")
        raise RuntimeError(f"{method} {path}: HTTP {r.status_code}: {msg}")
    return r
try:
    for i in range(120):
        if proc.poll() is not None: raise RuntimeError("Isolated server exited before readiness")
        try:
            r=sess.get(base+"/api/projects/",timeout=2)
            if r.status_code==200:break
        except requests.RequestException: pass
        time.sleep(1)
    else:raise RuntimeError("Isolated Label Studio API did not become ready")
    print("Isolated Label Studio API ready",flush=True)
    for name,title,source in [
        ("sql-response-evaluation","SQL Response Evaluation - synthetic fixture","label_studio_tasks.json"),
        ("annotation-quality-control","Indonesian Sentiment QC - synthetic gold controls","clean_export.json")]:
        config=(ROOT/name/"label_studio.xml").read_text(encoding="utf-8")
        tasks=json.loads((ROOT/name/source).read_text(encoding="utf-8"))
        project=api("POST","/api/projects/",json={"title":title,"label_config":config}).json()
        pid=project["id"]
        imp=api("POST",f"/api/projects/{pid}/import",json=tasks).json()
        exported=api("GET",f"/api/projects/{pid}/export",params={"exportType":"JSON","download_all_tasks":"true"}).json()
        if not isinstance(exported,list):raise RuntimeError("Expected JSON array from Label Studio")
        # Keep data and annotation result payloads only; strip user, internal IDs and timestamps.
        cleaned=[{"data":t["data"],"annotations":[{"result":a.get("result",[]),"was_cancelled":a.get("was_cancelled",False)} for a in t.get("annotations",[])]} for t in exported]
        (ROOT/(name+"-label-studio-export-sanitized.json")).write_text(json.dumps(cleaned,ensure_ascii=False,indent=2),encoding="utf-8")
        key="sample_id" if name=="annotation-quality-control" else "task_id"
        ids={x["data"][key] for x in cleaned}; expected={x["data"][key] for x in tasks}
        assert ids==expected and len(cleaned)==len(tasks),name
        annotation_count=sum(len(t["annotations"]) for t in cleaned)
        check={"project":name,"source_tasks":len(tasks),"imported_count":imp.get("task_count"),"exported_count":len(cleaned),"unique_source_ids":len(ids),"annotations_exported":annotation_count,"id_match":True}
        report["project_checks"].append(check);print(json.dumps(check),flush=True)
    # Validate the real clean-control export with existing QC engine
    subprocess.run([sys.executable,str(ROOT/"annotation-quality-control"/"qc.py"),"--export",str(ROOT/"annotation-quality-control-label-studio-export-sanitized.json"),"--output",str(ROOT/"live-qc-reports")],check=True)
    qc=json.loads((ROOT/"live-qc-reports"/"qc.json").read_text())
    assert qc["clean_source_ids"]==300 and not qc["findings"]
    report["qc_clean_control"]={"source_count":qc["source_count"],"clean_source_ids":qc["clean_source_ids"],"issues":qc["issue_counts"]}
    report["status"]="passed"
finally:
    proc.terminate()
    try:proc.wait(timeout=10)
    except subprocess.TimeoutExpired:proc.kill();proc.wait()
    log.close()
    safe=log_path.read_text(encoding="utf-8",errors="replace").replace(token,"<redacted>").replace(password,"<redacted>")
    log_path.write_text(safe,encoding="utf-8")
    (ROOT/"live-validation-report.json").write_text(json.dumps(report,indent=2),encoding="utf-8")
print(json.dumps(report),flush=True)
