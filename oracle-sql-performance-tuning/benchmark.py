"""Run in fresh lab schema. Creates indexes once; no existing data removed."""
import argparse, csv, getpass, os, statistics, time, json
from collections import Counter
from pathlib import Path
from cases import CASES, INDEXES

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--confirm-lab",action="store_true",required=True)
    ap.add_argument("--repeats",type=int,default=5)
    args=ap.parse_args()
    if args.repeats<3: ap.error("Use at least 3 repeats")
    import oracledb
    user=os.environ["ORACLE_USER"]
    dsn=os.environ["ORACLE_DSN"]
    password=getpass.getpass("Oracle lab schema password: ")
    out=Path(__file__).parent/"results"; out.mkdir(exist_ok=True)
    with oracledb.connect(user=user,password=password,dsn=dsn) as conn:
        cur=conn.cursor()
        # Refuse reruns in an already indexed lab; avoid an inconsistent baseline.
        cur.execute("SELECT COUNT(*) FROM user_indexes WHERE index_name LIKE 'RETAIL_IDX_%'")
        if cur.fetchone()[0]: raise SystemExit("Use a fresh lab without RETAIL_IDX_ indexes")
        metadata={"database_version":conn.version,"repeats":args.repeats}
        for table in ["customers","products","orders","order_items","payments"]:
            cur.execute("SELECT COUNT(*) FROM retail_"+table); metadata[table]=cur.fetchone()[0]
        (out/"environment.json").write_text(json.dumps(metadata,indent=2))
        def run(sql, tag):
            cur.execute(sql); ref=Counter(cur.fetchall())
            timings=[]
            for _ in range(args.repeats):
                start=time.perf_counter()
                cur.execute(sql); actual=Counter(cur.fetchall())
                timings.append((time.perf_counter()-start)*1000)
                if actual!=ref: raise AssertionError("Unstable result "+tag)
            cur.execute("EXPLAIN PLAN SET STATEMENT_ID = '"+tag+"' FOR "+sql)
            cur.execute("SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,:tag,'TYPICAL'))",tag=tag)
            (out/(tag+".txt")).write_text("\n".join(r[0] for r in cur))
            return ref, statistics.median(timings)
        before={name:run(base,"b_"+name) for name,base,fast in CASES}
        for ddl in INDEXES: cur.execute(ddl)
        cur.execute("BEGIN DBMS_STATS.GATHER_SCHEMA_STATS(USER,cascade=>TRUE); END;")
        rows=[]
        for name,base,fast in CASES:
            value,elapsed=run(fast,"a_"+name)
            original,base_time=before[name]
            equal=value==original
            rows.append([name,round(base_time,3),round(elapsed,3),equal,round(base_time/elapsed,3) if elapsed else None])
        with (out/"benchmark.csv").open("w",newline="") as f:
            w=csv.writer(f); w.writerow(["case","baseline_ms","optimized_ms","equivalent","speed_ratio"]); w.writerows(rows)
        if not all(row[3] for row in rows): raise AssertionError("A semantic mismatch was found")
        print("Completed",len(rows),"cases; results in",out)

if __name__=="__main__": main()
