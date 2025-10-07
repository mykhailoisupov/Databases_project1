# CTE to prepare base order data (customers + orders + order details + employees)
WITH customer_orders AS (
    SELECT
        c.customer_id,
        c.first_name AS customer_first_name,
        c.last_name AS customer_last_name,
        e.employee_id,
        e.first_name AS employee_first_name,
        e.last_name AS employee_last_name,
        o.order_id,
        od.order_detail_id,
        od.product_id
    FROM Orders o
             LEFT JOIN Customers c ON c.customer_id = o.customer_id
             LEFT JOIN OrderDetails od ON od.order_id = o.order_id
             LEFT JOIN Employees e ON o.employee_id = e.employee_id
)

# Main query: employees with orders
SELECT
    co.customer_first_name,
    co.customer_last_name,
    co.employee_first_name,
    co.employee_last_name,
    COUNT(DISTINCT co.order_id) AS total_orders,

    # Subquery to get all products per customer
    (SELECT GROUP_CONCAT(p.product_name)
     FROM customer_orders sub_co
              LEFT JOIN Products p ON sub_co.product_id = p.product_id
     WHERE sub_co.customer_id = co.customer_id
    ) AS products_list

FROM customer_orders co
GROUP BY co.customer_id, co.employee_id, co.customer_first_name, co.customer_last_name, co.employee_first_name, co.employee_last_name

UNION

# Employees without orders
SELECT
    NULL AS customer_first_name,
    NULL AS customer_last_name,
    e.first_name AS employee_first_name,
    e.last_name AS employee_last_name,
    0 AS total_orders,
    NULL AS products_list
FROM Employees e
         LEFT JOIN Orders o ON e.employee_id = o.employee_id
WHERE o.order_id IS NULL

ORDER BY total_orders DESC
LIMIT 10;
