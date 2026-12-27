whenever sqlerror exit sql.sqlcode rollback
-- Populate summary table once. Caller owns transaction and must commit after validation.
CREATE OR REPLACE PROCEDURE retail_refresh_totals AS
 CURSOR c IS SELECT order_id,SUM(qty*unit_price_cents) amount_cents FROM retail_order_items GROUP BY order_id;
 TYPE numtab IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
 ids numtab; amounts numtab;
BEGIN
 DELETE FROM retail_order_totals;
 OPEN c;
 LOOP
   FETCH c BULK COLLECT INTO ids,amounts LIMIT 1000;
   EXIT WHEN ids.COUNT=0;
   FORALL i IN 1..ids.COUNT
     INSERT INTO retail_order_totals VALUES(ids(i),amounts(i));
 END LOOP;
 CLOSE c;
END;
/
SHOW ERRORS
