"""Generate a deterministic benchmark and independent Python reference results."""
import json, sqlite3, csv
from pathlib import Path
from collections import defaultdict
ROOT=Path(__file__).parent
CUSTOMERS=[(i,(i-1)%10+1) for i in range(1,41)]
# Last four customers have no orders; statuses and amounts intentionally varied.
ORDERS=[(i,(i*7)%36+1, (i*11)%12+1, ["COMPLETE","PENDING","CANCELLED"][i%3], (i*137)%12000+100) for i in range(1,181)]
PAYMENTS=[(i*2,o[0],o[4]//2,"PAID") for i,o in enumerate(ORDERS,1) if o[0]%3==0]
PAYMENTS += [(i*2+1,o[0],o[4]-o[4]//2,"PAID") for i,o in enumerate(ORDERS,1) if o[0]%6==0]
PAYMENTS += [(1000+i,o[0],o[4],"PENDING") for i,o in enumerate(ORDERS,1) if o[0]%3!=0]
SCHEMA=[
 'CREATE TABLE eval_customers (customer_id INTEGER PRIMARY KEY, region_id INTEGER NOT NULL)',
 'CREATE TABLE eval_orders (order_id INTEGER PRIMARY KEY, customer_id INTEGER NOT NULL REFERENCES eval_customers(customer_id), month_no INTEGER NOT NULL, status VARCHAR(10) NOT NULL, amount_cents INTEGER NOT NULL)',
 'CREATE TABLE eval_payments (payment_id INTEGER PRIMARY KEY, order_id INTEGER NOT NULL REFERENCES eval_orders(order_id), amount_cents INTEGER NOT NULL, status VARCHAR(10) NOT NULL)'
]
TABLES=[("eval_customers",CUSTOMERS),("eval_orders",ORDERS),("eval_payments",PAYMENTS)]
def sqlite_fixture():
    c=sqlite3.connect(":memory:")
    for ddl in SCHEMA: c.execute(ddl)
    for name,rows in TABLES: c.executemany("INSERT INTO "+name+" VALUES ("+",".join("?" for _ in rows[0])+")",rows)
    return c

def tasks():
    result=[]
    def add(family,n,difficulty,prompt,sql,expected,mistake):
        result.append(dict(id=f"SQL-{len(result)+1:03}",family=family,difficulty=difficulty,prompt=prompt,reference_sql=sql,expected_rows=expected,common_error=mistake))
    for n in range(1,11):
        selected=[o for o in ORDERS if o[2]==n]
        add("filter",n,"basic",f"List order IDs for month {n}, in ascending order.",
            f"SELECT order_id FROM eval_orders WHERE month_no={n} ORDER BY order_id",[[o[0]] for o in selected],"Wrong filter or missing rows.")
        add("aggregate",n,"basic",f"Return count and total amount in cents for month {n}; include all statuses and return zero for empty totals.",
            f"SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no={n}",[[len(selected),sum(o[4] for o in selected)]],"Filtering status accidentally or mishandling NULL.")
        cust=[c[0] for c in CUSTOMERS if c[1]==n]
        add("left_join",n,"intermediate",f"For region {n}, show customer ID and order count (including zero-order customers), sorted by customer ID.",
            f"SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id={n} GROUP BY c.customer_id ORDER BY c.customer_id",
            [[i,sum(o[1]==i for o in ORDERS)] for i in cust],"INNER JOIN or COUNT(*) loses zero-order semantics.")
        add("conditional_aggregation",n,"intermediate",f"For month {n}, show completed and cancelled counts as two columns.",
            f"SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no={n}",
            [[sum(o[3]=="COMPLETE" for o in selected),sum(o[3]=="CANCELLED" for o in selected)]],"Mixing statuses or NULL on empty input.")
        paid={p[1] for p in PAYMENTS if p[3]=="PAID"}
        add("exists",n,"intermediate",f"List distinct order IDs for month {n} that have a PAID payment; sort by ID.",
            f"SELECT o.order_id FROM eval_orders o WHERE o.month_no={n} AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id",
            [[o[0]] for o in selected if o[0] in paid],"Joining split payments yields duplicate orders.")
        add("anti_join",n,"intermediate",f"List order IDs for month {n} with no PAID payment; sort by ID.",
            f"SELECT o.order_id FROM eval_orders o WHERE o.month_no={n} AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id",
            [[o[0]] for o in selected if o[0] not in paid],"Confusing no payment with no paid payment.")
        add("reconciliation",n,"advanced",f"For month {n}, return order ID, order amount, and sum of PAID payment cents (zero if none). Sort by ID.",
            f"SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no={n} ORDER BY o.order_id",
            [[o[0],o[4],sum(p[2] for p in PAYMENTS if p[1]==o[0] and p[3]=="PAID")] for o in selected],"Joining raw payments inflates the order amount or drops unpaid rows.")
        ranked=sorted(selected,key=lambda o:(-o[4],o[0]))
        add("window_rank",n,"advanced",f"For month {n}, show order ID, amount and row number for the top 3 orders by amount descending, ID ascending. Sort by row number.",
            f"SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no={n}) t WHERE rn<=3 ORDER BY rn",
            [[o[0],o[4],i] for i,o in enumerate(ranked[:3],1)],"Nondeterministic tie-break or ranking before filter.")
        total=0; expected=[]
        for o in selected:
            total+=o[4]; expected.append([o[0],total])
        add("running_total",n,"advanced",f"For month {n}, show order ID and cumulative amount in ID order. Sort by ID.",
            f"SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no={n} ORDER BY order_id",
            expected,"Missing window ordering or filtering after cumulative sum.")
        add("having",n,"advanced",f"List customer ID and total order amount for month {n} where total exceeds 9000 cents; sort by customer ID.",
            f"SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no={n} GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id",
            [[i,sum(o[4] for o in selected if o[1]==i)] for i in sorted({o[1] for o in selected}) if sum(o[4] for o in selected if o[1]==i)>9000],
            "WHERE on per-order amount is not equivalent to HAVING on totals.")
    return result

def build():
    ts=tasks()
    c=sqlite_fixture()
    for t in ts:
        actual=[list(row) for row in c.execute(t["reference_sql"])]
        assert actual==t["expected_rows"], t["id"]
    (ROOT/"benchmark.json").write_text(json.dumps(ts,indent=2),encoding="utf-8")
    (ROOT/"label_studio_tasks.json").write_text(json.dumps([{"data":{"task_id":t["id"],"prompt":t["prompt"],"reference_sql":t["reference_sql"],"candidate_sql":"<replace with candidate response>"}} for t in ts],indent=2),encoding="utf-8")
    def quote(v): return "'"+v.replace("'","''")+"'" if isinstance(v,str) else str(v)
    sql=["whenever sqlerror exit sql.sqlcode rollback"]+[s.replace("INTEGER","NUMBER").replace("VARCHAR(","VARCHAR2(")+";" for s in SCHEMA]
    for name,rows in TABLES: sql += ["INSERT INTO "+name+" VALUES ("+",".join(map(quote,r))+");" for r in rows]
    sql.append("COMMIT;")
    (ROOT/"oracle_fixture.sql").write_text("\n".join(sql)+"\n",encoding="utf-8")
    print("Validated",len(ts),"reference queries against independent Python calculations in SQLite")
if __name__=="__main__": build()
