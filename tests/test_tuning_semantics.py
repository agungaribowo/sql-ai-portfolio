import sqlite3, unittest, importlib.util, re
from collections import Counter
from datetime import datetime, timedelta
from pathlib import Path
P=Path(__file__).resolve().parents[1]/"oracle-sql-performance-tuning"/"cases.py"
spec=importlib.util.spec_from_file_location("tuning_cases",P); cases=importlib.util.module_from_spec(spec); spec.loader.exec_module(cases)

def translate(sql):
    # Limited translation for the specific DATE literals and TO_CHAR/TRUNC cases in this exercise.
    sql=re.sub(r"DATE '([0-9-]+)'",r"'\1'",sql)
    sql=re.sub(r"TRUNC\(([^()]+)\)",r"date(\1)",sql)
    sql=re.sub(r"TO_CHAR\(([^(),]+),'YYYYMM'\)",r"strftime('%Y%m',\1)",sql)
    sql=re.sub(r"TO_CHAR\(([^()]+)\)",r"CAST(\1 AS TEXT)",sql)
    return sql

class TuningSemantics(unittest.TestCase):
    def test_rewrites_on_small_portable_fixture(self):
        c=sqlite3.connect(":memory:")
        c.executescript("""
        CREATE TABLE retail_customers(customer_id INTEGER PRIMARY KEY,region_id INTEGER);
        CREATE TABLE retail_products(product_id INTEGER PRIMARY KEY,category_id INTEGER,price_cents INTEGER);
        CREATE TABLE retail_orders(order_id INTEGER PRIMARY KEY,customer_id INTEGER,order_date TEXT,status TEXT);
        CREATE TABLE retail_order_items(item_id INTEGER PRIMARY KEY,order_id INTEGER,product_id INTEGER,qty INTEGER,unit_price_cents INTEGER);
        CREATE TABLE retail_payments(payment_id INTEGER PRIMARY KEY,order_id INTEGER,amount_cents INTEGER,status TEXT);
        """)
        c.executemany("INSERT INTO retail_customers VALUES (?,?)",[(i,i%10+1) for i in range(1200,1251)])
        c.executemany("INSERT INTO retail_products VALUES (?,?,?)",[(i,i%20+1,100+i*11) for i in range(100,151)])
        start=datetime(2024,1,1)
        orders=[(1000+i,1200+i%51,(start+timedelta(days=i%365,hours=i%24)).strftime("%Y-%m-%d %H:%M:%S"),["COMPLETE","CANCELLED","PENDING"][i%3]) for i in range(1,1001)]
        c.executemany("INSERT INTO retail_orders VALUES (?,?,?,?)",orders)
        items=[(j*3+k,o[0],100+(j+k)%51,1+(j+k)%5,1000+j) for j,o in enumerate(orders,1) for k in range(3)]
        c.executemany("INSERT INTO retail_order_items VALUES (?,?,?,?,?)",items)
        payments=[(i,o[0],10000+i,"PAID" if i%2 else "PENDING") for i,o in enumerate(orders,1)]
        c.executemany("INSERT INTO retail_payments VALUES (?,?,?,?)",payments)
        for name,before,after in cases.CASES:
            with self.subTest(name=name):
                old=Counter(c.execute(translate(before)).fetchall())
                new=Counter(c.execute(translate(after)).fetchall())
                self.assertEqual(old,new)
