-- CTE to prepare base order data
WITH customer_orders AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        e.employee_id,
        e.first_name AS emp_first_name,
        e.last_name AS emp_last_name,
        o.order_id,
        od.order_detail_id,
        od.product_id
    FROM Orders o
             LEFT JOIN Customers c ON c.customer_id = o.customer_id
             LEFT JOIN OrderDetails od ON od.order_id = o.order_id
             LEFT JOIN Employees e ON o.employee_id = e.employee_id
)

-- Main query
SELECT
    co.first_name AS customer_first_name,
    co.last_name AS customer_last_name,
    co.emp_first_name AS employee_first_name,
    co.emp_last_name AS employee_last_name,
    COUNT(DISTINCT co.order_id) AS total_orders,

    -- Subquery to get all products per customer
    (SELECT GROUP_CONCAT(p.product_name)
     FROM customer_orders sub_co
              LEFT JOIN Products p ON sub_co.product_id = p.product_id
     WHERE sub_co.customer_id = co.customer_id
    ) AS products_list

FROM customer_orders co
WHERE co.order_detail_id IS NOT NULL
GROUP BY co.customer_id, co.first_name, co.last_name, co.employee_id, co.emp_first_name, co.emp_last_name
HAVING co.first_name != 'Taras'
ORDER BY total_orders DESC
LIMIT 5;
