whenever sqlerror exit sql.sqlcode rollback
-- Run once after schema.sql. Pass the number of orders, e.g. @seed.sql 10000 or @seed.sql 1000000.
DEFINE order_count = &1
INSERT INTO retail_customers SELECT LEVEL, MOD(LEVEL,10)+1 FROM dual CONNECT BY LEVEL <= 50000;
INSERT INTO retail_products SELECT LEVEL, MOD(LEVEL,20)+1, MOD(LEVEL*173,50000)+100 FROM dual CONNECT BY LEVEL <= 10000;
INSERT INTO retail_orders
SELECT LEVEL, MOD(LEVEL*17,50000)+1, DATE '2024-01-01'+MOD(LEVEL*31,730)+MOD(LEVEL,24)/24,
CASE MOD(LEVEL,5) WHEN 0 THEN 'CANCELLED' WHEN 1 THEN 'PENDING' ELSE 'COMPLETE' END
FROM dual CONNECT BY LEVEL <= &order_count;
INSERT INTO retail_order_items
SELECT (o.order_id-1)*3+s.n,o.order_id,p.product_id,MOD(o.order_id+s.n,5)+1,p.price_cents
FROM retail_orders o CROSS JOIN (SELECT LEVEL n FROM dual CONNECT BY LEVEL<=3) s
JOIN retail_products p ON p.product_id=MOD(o.order_id*19+s.n*7,10000)+1;
INSERT INTO retail_payments
SELECT o.order_id,o.order_id,SUM(i.qty*i.unit_price_cents),
CASE WHEN o.status='COMPLETE' THEN 'PAID' ELSE 'PENDING' END
FROM retail_orders o JOIN retail_order_items i ON i.order_id=o.order_id GROUP BY o.order_id,o.status;
COMMIT;
BEGIN
 DBMS_STATS.GATHER_SCHEMA_STATS(USER, cascade=>TRUE);
END;
/
