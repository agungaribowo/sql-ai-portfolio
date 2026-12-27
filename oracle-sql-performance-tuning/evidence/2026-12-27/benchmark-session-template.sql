-- Session template from the actual run. For this isolated lab only.
-- The password placeholder is replaced in memory; never commit a password.
set echo off verify off feedback on pagesize 50000 linesize 160 trimspool on serveroutput on size unlimited define off
whenever sqlerror exit sql.sqlcode rollback
alter session set container=ORCLPDB;
alter user PORTFOLIO_LAB identified by "<generated-password>";
connect PORTFOLIO_LAB/"<generated-password>"@localhost:1521/ORCLPDB
whenever sqlerror exit sql.sqlcode rollback
set echo off verify off feedback on pagesize 50000 linesize 160 trimspool on serveroutput on size unlimited define off
alter session set nls_numeric_characters='.,';
column plan_table_output format a156
prompt === ORACLE 19C PORTFOLIO BENCHMARK ===
select user lab_user,sys_context('USERENV','CON_NAME') pdb_name from dual;
select 'CUSTOMERS' table_name,count(*) rows_count from retail_customers union all
select 'PRODUCTS',count(*) from retail_products union all
select 'ORDERS',count(*) from retail_orders union all
select 'ORDER_ITEMS',count(*) from retail_order_items union all
select 'PAYMENTS',count(*) from retail_payments;
declare n number; begin select count(*) into n from user_indexes where index_name like 'RETAIL_IDX_%'; if n<>0 then raise_application_error(-20001,'Expected fresh secondary index baseline'); end if; end;
/
prompt === PL/SQL BULK SUMMARY ===
set timing on
exec retail_refresh_totals;
set timing off
SELECT COUNT(*) AS FULL_SUMMARY_ROWS FROM retail_order_totals;
select count(*) as full_summary_mismatches from (
 select * from (SELECT order_id,amount_cents FROM retail_order_totals MINUS SELECT order_id,SUM(qty*unit_price_cents) FROM retail_order_items GROUP BY order_id)
 UNION ALL
 select * from (SELECT order_id,SUM(qty*unit_price_cents) FROM retail_order_items GROUP BY order_id MINUS SELECT order_id,amount_cents FROM retail_order_totals)
);
commit;
prompt === CASE BASELINE day_range ===
prompt SQL: SELECT order_id FROM retail_orders WHERE TRUNC(order_date)=DATE '2024-06-01'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT order_id FROM retail_orders WHERE TRUNC(order_date)=DATE '2024-06-01'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT order_id FROM retail_orders WHERE TRUNC(order_date)=DATE '2024-06-01'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|day_range|BASELINE|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='B_day_range' FOR SELECT order_id FROM retail_orders WHERE TRUNC(order_date)=DATE '2024-06-01';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'B_day_range','TYPICAL'));
prompt === END CASE ===
prompt === CASE BASELINE month_range ===
prompt SQL: SELECT COUNT(*) FROM retail_orders WHERE TO_CHAR(order_date,'YYYYMM')='202407'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders WHERE TO_CHAR(order_date,'YYYYMM')='202407'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders WHERE TO_CHAR(order_date,'YYYYMM')='202407'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|month_range|BASELINE|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='B_month_range' FOR SELECT COUNT(*) FROM retail_orders WHERE TO_CHAR(order_date,'YYYYMM')='202407';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'B_month_range','TYPICAL'));
prompt === END CASE ===
prompt === CASE BASELINE customer_history ===
prompt SQL: SELECT order_id FROM retail_orders WHERE TO_CHAR(customer_id)='1234'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT order_id FROM retail_orders WHERE TO_CHAR(customer_id)='1234'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT order_id FROM retail_orders WHERE TO_CHAR(customer_id)='1234'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|customer_history|BASELINE|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='B_customer_history' FOR SELECT order_id FROM retail_orders WHERE TO_CHAR(customer_id)='1234';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'B_customer_history','TYPICAL'));
prompt === END CASE ===
prompt === CASE BASELINE status_and_date ===
prompt SQL: SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND TRUNC(order_date)=DATE '2024-04-01'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND TRUNC(order_date)=DATE '2024-04-01'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND TRUNC(order_date)=DATE '2024-04-01'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|status_and_date|BASELINE|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='B_status_and_date' FOR SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND TRUNC(order_date)=DATE '2024-04-01';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'B_status_and_date','TYPICAL'));
prompt === END CASE ===
prompt === CASE BASELINE item_lookup ===
prompt SQL: SELECT item_id FROM retail_order_items WHERE TO_CHAR(order_id)='1234'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT item_id FROM retail_order_items WHERE TO_CHAR(order_id)='1234'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT item_id FROM retail_order_items WHERE TO_CHAR(order_id)='1234'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|item_lookup|BASELINE|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='B_item_lookup' FOR SELECT item_id FROM retail_order_items WHERE TO_CHAR(order_id)='1234';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'B_item_lookup','TYPICAL'));
prompt === END CASE ===
prompt === CASE BASELINE product_lookup ===
prompt SQL: SELECT SUM(qty) FROM retail_order_items WHERE TO_CHAR(product_id)='123'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT SUM(qty) FROM retail_order_items WHERE TO_CHAR(product_id)='123'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT SUM(qty) FROM retail_order_items WHERE TO_CHAR(product_id)='123'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|product_lookup|BASELINE|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='B_product_lookup' FOR SELECT SUM(qty) FROM retail_order_items WHERE TO_CHAR(product_id)='123';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'B_product_lookup','TYPICAL'));
prompt === END CASE ===
prompt === CASE BASELINE paid_exists ===
prompt SQL: SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND (SELECT COUNT(*) FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID')>0
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND (SELECT COUNT(*) FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID')>0~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND (SELECT COUNT(*) FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID')>0~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|paid_exists|BASELINE|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='B_paid_exists' FOR SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND (SELECT COUNT(*) FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID')>0;
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'B_paid_exists','TYPICAL'));
prompt === END CASE ===
prompt === CASE BASELINE region_count ===
prompt SQL: SELECT COUNT(*) FROM retail_orders WHERE customer_id IN (SELECT customer_id FROM retail_customers WHERE TO_CHAR(region_id)='3')
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders WHERE customer_id IN (SELECT customer_id FROM retail_customers WHERE TO_CHAR(region_id)='3')~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders WHERE customer_id IN (SELECT customer_id FROM retail_customers WHERE TO_CHAR(region_id)='3')~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|region_count|BASELINE|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='B_region_count' FOR SELECT COUNT(*) FROM retail_orders WHERE customer_id IN (SELECT customer_id FROM retail_customers WHERE TO_CHAR(region_id)='3');
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'B_region_count','TYPICAL'));
prompt === END CASE ===
prompt === CASE BASELINE category_sales ===
prompt SQL: SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i WHERE i.product_id IN (SELECT product_id FROM retail_products WHERE TO_CHAR(category_id)='5')
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i WHERE i.product_id IN (SELECT product_id FROM retail_products WHERE TO_CHAR(category_id)='5')~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i WHERE i.product_id IN (SELECT product_id FROM retail_products WHERE TO_CHAR(category_id)='5')~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|category_sales|BASELINE|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='B_category_sales' FOR SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i WHERE i.product_id IN (SELECT product_id FROM retail_products WHERE TO_CHAR(category_id)='5');
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'B_category_sales','TYPICAL'));
prompt === END CASE ===
prompt === CASE BASELINE payment_day ===
prompt SQL: SELECT SUM(p.amount_cents) FROM retail_payments p JOIN retail_orders o ON p.order_id=o.order_id WHERE TRUNC(o.order_date)=DATE '2024-05-01' AND p.status='PAID'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT SUM(p.amount_cents) FROM retail_payments p JOIN retail_orders o ON p.order_id=o.order_id WHERE TRUNC(o.order_date)=DATE '2024-05-01' AND p.status='PAID'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT SUM(p.amount_cents) FROM retail_payments p JOIN retail_orders o ON p.order_id=o.order_id WHERE TRUNC(o.order_date)=DATE '2024-05-01' AND p.status='PAID'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|payment_day|BASELINE|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='B_payment_day' FOR SELECT SUM(p.amount_cents) FROM retail_payments p JOIN retail_orders o ON p.order_id=o.order_id WHERE TRUNC(o.order_date)=DATE '2024-05-01' AND p.status='PAID';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'B_payment_day','TYPICAL'));
prompt === END CASE ===
prompt === ADD SECONDARY INDEXES ===
set timing on
CREATE INDEX retail_idx_o_dt ON retail_orders(order_date);
CREATE INDEX retail_idx_o_customer ON retail_orders(customer_id,order_date);
CREATE INDEX retail_idx_o_status ON retail_orders(status,order_date);
CREATE INDEX retail_idx_i_order ON retail_order_items(order_id);
CREATE INDEX retail_idx_i_product ON retail_order_items(product_id);
CREATE INDEX retail_idx_pay_order ON retail_payments(order_id,status);
CREATE INDEX retail_idx_c_region ON retail_customers(region_id);
CREATE INDEX retail_idx_p_category ON retail_products(category_id);
BEGIN DBMS_STATS.GATHER_SCHEMA_STATS(USER,cascade=>TRUE); END;
/
set timing off
prompt === CASE OPTIMIZED day_range ===
prompt SQL: SELECT order_id FROM retail_orders WHERE order_date>=DATE '2024-06-01' AND order_date<DATE '2024-06-02'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT order_id FROM retail_orders WHERE order_date>=DATE '2024-06-01' AND order_date<DATE '2024-06-02'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT order_id FROM retail_orders WHERE order_date>=DATE '2024-06-01' AND order_date<DATE '2024-06-02'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|day_range|OPTIMIZED|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='O_day_range' FOR SELECT order_id FROM retail_orders WHERE order_date>=DATE '2024-06-01' AND order_date<DATE '2024-06-02';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'O_day_range','TYPICAL'));
prompt === END CASE ===
prompt === CASE OPTIMIZED month_range ===
prompt SQL: SELECT COUNT(*) FROM retail_orders WHERE order_date>=DATE '2024-07-01' AND order_date<DATE '2024-08-01'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders WHERE order_date>=DATE '2024-07-01' AND order_date<DATE '2024-08-01'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders WHERE order_date>=DATE '2024-07-01' AND order_date<DATE '2024-08-01'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|month_range|OPTIMIZED|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='O_month_range' FOR SELECT COUNT(*) FROM retail_orders WHERE order_date>=DATE '2024-07-01' AND order_date<DATE '2024-08-01';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'O_month_range','TYPICAL'));
prompt === END CASE ===
prompt === CASE OPTIMIZED customer_history ===
prompt SQL: SELECT order_id FROM retail_orders WHERE customer_id=1234
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT order_id FROM retail_orders WHERE customer_id=1234~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT order_id FROM retail_orders WHERE customer_id=1234~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|customer_history|OPTIMIZED|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='O_customer_history' FOR SELECT order_id FROM retail_orders WHERE customer_id=1234;
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'O_customer_history','TYPICAL'));
prompt === END CASE ===
prompt === CASE OPTIMIZED status_and_date ===
prompt SQL: SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND order_date>=DATE '2024-04-01' AND order_date<DATE '2024-04-02'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND order_date>=DATE '2024-04-01' AND order_date<DATE '2024-04-02'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND order_date>=DATE '2024-04-01' AND order_date<DATE '2024-04-02'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|status_and_date|OPTIMIZED|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='O_status_and_date' FOR SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND order_date>=DATE '2024-04-01' AND order_date<DATE '2024-04-02';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'O_status_and_date','TYPICAL'));
prompt === END CASE ===
prompt === CASE OPTIMIZED item_lookup ===
prompt SQL: SELECT item_id FROM retail_order_items WHERE order_id=1234
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT item_id FROM retail_order_items WHERE order_id=1234~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT item_id FROM retail_order_items WHERE order_id=1234~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|item_lookup|OPTIMIZED|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='O_item_lookup' FOR SELECT item_id FROM retail_order_items WHERE order_id=1234;
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'O_item_lookup','TYPICAL'));
prompt === END CASE ===
prompt === CASE OPTIMIZED product_lookup ===
prompt SQL: SELECT SUM(qty) FROM retail_order_items WHERE product_id=123
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT SUM(qty) FROM retail_order_items WHERE product_id=123~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT SUM(qty) FROM retail_order_items WHERE product_id=123~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|product_lookup|OPTIMIZED|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='O_product_lookup' FOR SELECT SUM(qty) FROM retail_order_items WHERE product_id=123;
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'O_product_lookup','TYPICAL'));
prompt === END CASE ===
prompt === CASE OPTIMIZED paid_exists ===
prompt SQL: SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND EXISTS (SELECT 1 FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID')
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND EXISTS (SELECT 1 FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID')~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND EXISTS (SELECT 1 FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID')~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|paid_exists|OPTIMIZED|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='O_paid_exists' FOR SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND EXISTS (SELECT 1 FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID');
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'O_paid_exists','TYPICAL'));
prompt === END CASE ===
prompt === CASE OPTIMIZED region_count ===
prompt SQL: SELECT COUNT(*) FROM retail_orders o JOIN retail_customers c ON c.customer_id=o.customer_id WHERE c.region_id=3
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders o JOIN retail_customers c ON c.customer_id=o.customer_id WHERE c.region_id=3~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT COUNT(*) FROM retail_orders o JOIN retail_customers c ON c.customer_id=o.customer_id WHERE c.region_id=3~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|region_count|OPTIMIZED|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='O_region_count' FOR SELECT COUNT(*) FROM retail_orders o JOIN retail_customers c ON c.customer_id=o.customer_id WHERE c.region_id=3;
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'O_region_count','TYPICAL'));
prompt === END CASE ===
prompt === CASE OPTIMIZED category_sales ===
prompt SQL: SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i JOIN retail_products p ON p.product_id=i.product_id WHERE p.category_id=5
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i JOIN retail_products p ON p.product_id=i.product_id WHERE p.category_id=5~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i JOIN retail_products p ON p.product_id=i.product_id WHERE p.category_id=5~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|category_sales|OPTIMIZED|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='O_category_sales' FOR SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i JOIN retail_products p ON p.product_id=i.product_id WHERE p.category_id=5;
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'O_category_sales','TYPICAL'));
prompt === END CASE ===
prompt === CASE OPTIMIZED payment_day ===
prompt SQL: SELECT SUM(p.amount_cents) FROM retail_orders o JOIN retail_payments p ON p.order_id=o.order_id WHERE o.order_date>=DATE '2024-05-01' AND o.order_date<DATE '2024-05-02' AND p.status='PAID'
DECLARE
  TYPE values_t IS TABLE OF NUMBER;
  vals values_t;
  timings SYS.ODCINUMBERLIST:=SYS.ODCINUMBERLIST();
  t0 TIMESTAMP WITH TIME ZONE;
  delta INTERVAL DAY(2) TO SECOND(9);
  med NUMBER;
BEGIN
  EXECUTE IMMEDIATE q'~SELECT SUM(p.amount_cents) FROM retail_orders o JOIN retail_payments p ON p.order_id=o.order_id WHERE o.order_date>=DATE '2024-05-01' AND o.order_date<DATE '2024-05-02' AND p.status='PAID'~' BULK COLLECT INTO vals;
  FOR i IN 1..5 LOOP
    t0:=SYSTIMESTAMP;
    EXECUTE IMMEDIATE q'~SELECT SUM(p.amount_cents) FROM retail_orders o JOIN retail_payments p ON p.order_id=o.order_id WHERE o.order_date>=DATE '2024-05-01' AND o.order_date<DATE '2024-05-02' AND p.status='PAID'~' BULK COLLECT INTO vals;
    delta:=SYSTIMESTAMP-t0;
    timings.EXTEND;
    timings(timings.COUNT):=(EXTRACT(DAY FROM delta)*86400+EXTRACT(HOUR FROM delta)*3600+EXTRACT(MINUTE FROM delta)*60+EXTRACT(SECOND FROM delta))*1000;
  END LOOP;
  SELECT MEDIAN(column_value) INTO med FROM TABLE(timings);
  DBMS_OUTPUT.PUT_LINE('METRIC|payment_day|OPTIMIZED|'||TO_CHAR(med,'FM999999990D000')||'|'||vals.COUNT);
END;
/
EXPLAIN PLAN SET STATEMENT_ID='O_payment_day' FOR SELECT SUM(p.amount_cents) FROM retail_orders o JOIN retail_payments p ON p.order_id=o.order_id WHERE o.order_date>=DATE '2024-05-01' AND o.order_date<DATE '2024-05-02' AND p.status='PAID';
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'O_payment_day','TYPICAL'));
prompt === END CASE ===
prompt === CHECK RESULTS MATCH ===
prompt EQUIVALENCE|day_range
SELECT COUNT(*) AS differences FROM (SELECT * FROM (SELECT order_id FROM retail_orders WHERE TRUNC(order_date)=DATE '2024-06-01' MINUS SELECT order_id FROM retail_orders WHERE order_date>=DATE '2024-06-01' AND order_date<DATE '2024-06-02') UNION ALL SELECT * FROM (SELECT order_id FROM retail_orders WHERE order_date>=DATE '2024-06-01' AND order_date<DATE '2024-06-02' MINUS SELECT order_id FROM retail_orders WHERE TRUNC(order_date)=DATE '2024-06-01'));
prompt EQUIVALENCE|month_range
SELECT COUNT(*) AS differences FROM (SELECT * FROM (SELECT COUNT(*) FROM retail_orders WHERE TO_CHAR(order_date,'YYYYMM')='202407' MINUS SELECT COUNT(*) FROM retail_orders WHERE order_date>=DATE '2024-07-01' AND order_date<DATE '2024-08-01') UNION ALL SELECT * FROM (SELECT COUNT(*) FROM retail_orders WHERE order_date>=DATE '2024-07-01' AND order_date<DATE '2024-08-01' MINUS SELECT COUNT(*) FROM retail_orders WHERE TO_CHAR(order_date,'YYYYMM')='202407'));
prompt EQUIVALENCE|customer_history
SELECT COUNT(*) AS differences FROM (SELECT * FROM (SELECT order_id FROM retail_orders WHERE TO_CHAR(customer_id)='1234' MINUS SELECT order_id FROM retail_orders WHERE customer_id=1234) UNION ALL SELECT * FROM (SELECT order_id FROM retail_orders WHERE customer_id=1234 MINUS SELECT order_id FROM retail_orders WHERE TO_CHAR(customer_id)='1234'));
prompt EQUIVALENCE|status_and_date
SELECT COUNT(*) AS differences FROM (SELECT * FROM (SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND TRUNC(order_date)=DATE '2024-04-01' MINUS SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND order_date>=DATE '2024-04-01' AND order_date<DATE '2024-04-02') UNION ALL SELECT * FROM (SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND order_date>=DATE '2024-04-01' AND order_date<DATE '2024-04-02' MINUS SELECT COUNT(*) FROM retail_orders WHERE status='COMPLETE' AND TRUNC(order_date)=DATE '2024-04-01'));
prompt EQUIVALENCE|item_lookup
SELECT COUNT(*) AS differences FROM (SELECT * FROM (SELECT item_id FROM retail_order_items WHERE TO_CHAR(order_id)='1234' MINUS SELECT item_id FROM retail_order_items WHERE order_id=1234) UNION ALL SELECT * FROM (SELECT item_id FROM retail_order_items WHERE order_id=1234 MINUS SELECT item_id FROM retail_order_items WHERE TO_CHAR(order_id)='1234'));
prompt EQUIVALENCE|product_lookup
SELECT COUNT(*) AS differences FROM (SELECT * FROM (SELECT SUM(qty) FROM retail_order_items WHERE TO_CHAR(product_id)='123' MINUS SELECT SUM(qty) FROM retail_order_items WHERE product_id=123) UNION ALL SELECT * FROM (SELECT SUM(qty) FROM retail_order_items WHERE product_id=123 MINUS SELECT SUM(qty) FROM retail_order_items WHERE TO_CHAR(product_id)='123'));
prompt EQUIVALENCE|paid_exists
SELECT COUNT(*) AS differences FROM (SELECT * FROM (SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND (SELECT COUNT(*) FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID')>0 MINUS SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND EXISTS (SELECT 1 FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID')) UNION ALL SELECT * FROM (SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND EXISTS (SELECT 1 FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID') MINUS SELECT o.order_id FROM retail_orders o WHERE o.customer_id=1234 AND (SELECT COUNT(*) FROM retail_payments p WHERE p.order_id=o.order_id AND p.status='PAID')>0));
prompt EQUIVALENCE|region_count
SELECT COUNT(*) AS differences FROM (SELECT * FROM (SELECT COUNT(*) FROM retail_orders WHERE customer_id IN (SELECT customer_id FROM retail_customers WHERE TO_CHAR(region_id)='3') MINUS SELECT COUNT(*) FROM retail_orders o JOIN retail_customers c ON c.customer_id=o.customer_id WHERE c.region_id=3) UNION ALL SELECT * FROM (SELECT COUNT(*) FROM retail_orders o JOIN retail_customers c ON c.customer_id=o.customer_id WHERE c.region_id=3 MINUS SELECT COUNT(*) FROM retail_orders WHERE customer_id IN (SELECT customer_id FROM retail_customers WHERE TO_CHAR(region_id)='3')));
prompt EQUIVALENCE|category_sales
SELECT COUNT(*) AS differences FROM (SELECT * FROM (SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i WHERE i.product_id IN (SELECT product_id FROM retail_products WHERE TO_CHAR(category_id)='5') MINUS SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i JOIN retail_products p ON p.product_id=i.product_id WHERE p.category_id=5) UNION ALL SELECT * FROM (SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i JOIN retail_products p ON p.product_id=i.product_id WHERE p.category_id=5 MINUS SELECT SUM(i.qty*i.unit_price_cents) FROM retail_order_items i WHERE i.product_id IN (SELECT product_id FROM retail_products WHERE TO_CHAR(category_id)='5')));
prompt EQUIVALENCE|payment_day
SELECT COUNT(*) AS differences FROM (SELECT * FROM (SELECT SUM(p.amount_cents) FROM retail_payments p JOIN retail_orders o ON p.order_id=o.order_id WHERE TRUNC(o.order_date)=DATE '2024-05-01' AND p.status='PAID' MINUS SELECT SUM(p.amount_cents) FROM retail_orders o JOIN retail_payments p ON p.order_id=o.order_id WHERE o.order_date>=DATE '2024-05-01' AND o.order_date<DATE '2024-05-02' AND p.status='PAID') UNION ALL SELECT * FROM (SELECT SUM(p.amount_cents) FROM retail_orders o JOIN retail_payments p ON p.order_id=o.order_id WHERE o.order_date>=DATE '2024-05-01' AND o.order_date<DATE '2024-05-02' AND p.status='PAID' MINUS SELECT SUM(p.amount_cents) FROM retail_payments p JOIN retail_orders o ON p.order_id=o.order_id WHERE TRUNC(o.order_date)=DATE '2024-05-01' AND p.status='PAID'));
prompt === BENCHMARK COMPLETE ===
exit
