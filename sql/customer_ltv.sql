SELECT 
    t."Customer ID" AS customer_id,
    COUNT(DISTINCT t.Invoice) AS num_orders,
    SUM(t.TotalPrice) AS total_spent,
    AVG(t.TotalPrice) AS avg_order_value,
    MIN(t.InvoiceDate) AS first_purchase,
    MAX(t.InvoiceDate) AS last_purchase

FROM transactions t

WHERE t."Customer ID" IS NOT NULL

GROUP BY t."Customer ID"

ORDER BY total_spent DESC;


