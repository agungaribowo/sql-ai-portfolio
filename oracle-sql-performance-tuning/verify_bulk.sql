whenever sqlerror exit sql.sqlcode rollback
-- Run in lab schema after @bulk_totals.sql and EXEC retail_refresh_totals.
-- Verify exact set equality; fail if any summary differs, including missing/extra orders.
DECLARE
 differences NUMBER;
BEGIN
 SELECT COUNT(*) INTO differences FROM (
   SELECT order_id, amount_cents FROM (
     SELECT order_id, SUM(qty*unit_price_cents) amount_cents FROM retail_order_items GROUP BY order_id
     MINUS
     SELECT order_id, amount_cents FROM retail_order_totals
   )
   UNION ALL
   SELECT order_id, amount_cents FROM (
     SELECT order_id, amount_cents FROM retail_order_totals
     MINUS
     SELECT order_id, SUM(qty*unit_price_cents) amount_cents FROM retail_order_items GROUP BY order_id
   )
 );
 IF differences<>0 THEN RAISE_APPLICATION_ERROR(-20001,'Summary mismatch: '||differences); END IF;
 DBMS_OUTPUT.PUT_LINE('Summary matches direct aggregation.');
END;
/
