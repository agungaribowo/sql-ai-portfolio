whenever sqlerror exit sql.sqlcode rollback
-- Run in a NEW dedicated lab schema, never in production.
CREATE TABLE retail_customers (customer_id NUMBER PRIMARY KEY, region_id NUMBER NOT NULL);
CREATE TABLE retail_products (product_id NUMBER PRIMARY KEY, category_id NUMBER NOT NULL, price_cents NUMBER NOT NULL);
CREATE TABLE retail_orders (
  order_id NUMBER PRIMARY KEY, customer_id NUMBER NOT NULL REFERENCES retail_customers,
  order_date DATE NOT NULL, status VARCHAR2(12) NOT NULL
);
CREATE TABLE retail_order_items (
  item_id NUMBER PRIMARY KEY, order_id NUMBER NOT NULL REFERENCES retail_orders,
  product_id NUMBER NOT NULL REFERENCES retail_products, qty NUMBER NOT NULL, unit_price_cents NUMBER NOT NULL
);
CREATE TABLE retail_payments (
  payment_id NUMBER PRIMARY KEY, order_id NUMBER NOT NULL REFERENCES retail_orders,
  amount_cents NUMBER NOT NULL, status VARCHAR2(12) NOT NULL
);
CREATE TABLE retail_order_totals (order_id NUMBER PRIMARY KEY, amount_cents NUMBER NOT NULL);
