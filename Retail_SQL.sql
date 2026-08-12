create database retail_analytics;
use retail_analytics;

SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS active_customers,
    SUM(sales_amount) AS total_revenue,
    SUM(quantity) AS total_units_sold,
    ROUND(AVG(sales_amount), 2) AS average_order_value,
    ROUND(SUM(shipping_cost), 2) AS total_shipping_cost
FROM sales_transaction;

SELECT 
    i.category,
    COUNT(s.order_id) AS total_orders,
    SUM(s.quantity) AS units_sold,
    SUM(s.sales_amount) AS total_revenue,
    SUM(i.stock_on_hand) AS total_current_stock,
    ROUND(SUM(i.stock_on_hand * i.unit_cost), 2) AS total_stock_value
FROM inventory_warehouse i
LEFT JOIN sales_transaction s ON i.product_id = s.product_id
GROUP BY i.category
ORDER BY total_revenue DESC;

SELECT 
    c.region,
    c.loyalty_tier,
    COUNT(DISTINCT c.customer_id) AS customer_count,
    COUNT(s.order_id) AS total_orders,
    SUM(s.sales_amount) AS total_revenue
FROM customer_master c
LEFT JOIN sales_transaction s ON c.customer_id = s.customer_id
GROUP BY c.region, c.loyalty_tier
ORDER BY c.region, total_revenue DESC;

SELECT 
    fulfillment_status,
    COUNT(order_id) AS order_count,
    ROUND(COUNT(order_id) * 100.0 / (SELECT COUNT(*) FROM sales_transaction), 2) AS status_percentage,
    ROUND(AVG(shipping_delay_days), 1) AS avg_delay_days,
    ROUND(AVG(shipping_cost), 2) AS avg_shipping_cost
FROM sales_transaction
GROUP BY fulfillment_status;


SELECT 
    product_id,
    category,
    stock_on_hand,
    reorder_point,
    unit_cost,
    CASE 
        WHEN stock_on_hand <= reorder_point THEN 'Reorder Required'
        ELSE 'Sufficient Stock'
    END AS stock_status
FROM inventory_warehouse
ORDER BY (stock_on_hand - reorder_point) ASC;

