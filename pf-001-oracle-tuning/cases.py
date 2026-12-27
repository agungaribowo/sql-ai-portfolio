"""Ten pairs with equivalent result sets; optimization is a hypothesis until measured."""
INDEXES = [
 "CREATE INDEX pf_idx_o_dt ON pf_orders(order_date)",
 "CREATE INDEX pf_idx_o_customer ON pf_orders(customer_id,order_date)",
 "CREATE INDEX pf_idx_o_status ON pf_orders(status,order_date)",
 "CREATE INDEX pf_idx_i_order ON pf_order_items(order_id)",
 "CREATE INDEX pf_idx_i_product ON pf_order_items(product_id)",
 "CREATE INDEX pf_idx_pay_order ON pf_payments(order_id,status)",
 "CREATE INDEX pf_idx_c_region ON pf_customers(region_id)",
 "CREATE INDEX pf_idx_p_category ON pf_products(category_id)"
]
CASES = [
("day_range", "SELECT order_id FROM pf_orders WHERE TRUNC(order_date)=DATE '2024-06-01'",
 "SELECT order_id FROM pf_orders WHERE order_date>=DATE '2024-06-01' AND order_date<DATE '2024-06-02'"),
("month_range", "SELECT COUNT(*) FROM pf_orders WHERE TO_CHAR(order_date,'YYYYMM')='202407'",
 "SELECT COUNT(*) FROM pf_orders WHERE order_date>=DATE '2024-07-01' AND order_date<DATE '2024-08-01'"),
("customer_history", "SELECT order_id FROM pf_orders WHERE TO_CHAR(customer_id)='1234'",
 "SELECT order_id FROM pf_orders WHERE customer_id=1234"),
("status_and_date", "SELECT COUNT(*) FROM pf_orders WHERE status='COMPLETE' AND TRUNC(order_date)=DATE '2024-04-01'",
 "SELECT COUNT(*) FROM pf_orders WHERE status='COMPLETE' AND order_date>=DATE '2024-04-01' AND order_date<DATE '2024-04-02'"),
("item_lookup", "SELECT item_id FROM pf_order_items WHERE TO_CHAR(order_id)='1234'",
 "SELECT item_id FROM pf_order_items WHERE order_id=1234"),
("product_lookup", "SELECT SUM(qty) FROM pf_order_items WHERE TO_CHAR(product_id)='123'",
 "SELECT SUM(qty) FROM pf_order_items WHERE product_id=123"),
("paid_exists", "SELECT o.order_id FROM pf_orders o WHERE o.customer_id=1234 AND (SELECT COUNT(*) FROM pf_payments p WHERE p.order_id=o.order_id AND p.status='PAID')>0",
 "SELECT o.order_id FROM pf_orders o WHERE o.customer_id=1234 AND EXISTS (SELECT 1 FROM pf_payments p WHERE p.order_id=o.order_id AND p.status='PAID')"),
("region_count","SELECT COUNT(*) FROM pf_orders WHERE customer_id IN (SELECT customer_id FROM pf_customers WHERE TO_CHAR(region_id)='3')",
 "SELECT COUNT(*) FROM pf_orders o JOIN pf_customers c ON c.customer_id=o.customer_id WHERE c.region_id=3"),
("category_sales", "SELECT SUM(i.qty*i.unit_price_cents) FROM pf_order_items i WHERE i.product_id IN (SELECT product_id FROM pf_products WHERE TO_CHAR(category_id)='5')",
 "SELECT SUM(i.qty*i.unit_price_cents) FROM pf_order_items i JOIN pf_products p ON p.product_id=i.product_id WHERE p.category_id=5"),
("payment_day", "SELECT SUM(p.amount_cents) FROM pf_payments p JOIN pf_orders o ON p.order_id=o.order_id WHERE TRUNC(o.order_date)=DATE '2024-05-01' AND p.status='PAID'",
 "SELECT SUM(p.amount_cents) FROM pf_orders o JOIN pf_payments p ON p.order_id=o.order_id WHERE o.order_date>=DATE '2024-05-01' AND o.order_date<DATE '2024-05-02' AND p.status='PAID'"),
]
