WITH customers AS (
    SELECT
        customer_id,
        first_name,
        last_name
    FROM {{ source('s1', 'customers') }}
),

orders AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        status
    FROM {{ source('s1', 'orders') }}
),

customer_orders AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS most_recent_order_date,
        COUNT(*) AS number_of_orders
    FROM {{ source('s1', 'orders') }}
    GROUP BY 1
),

final AS (
    SELECT
        customers.customer_id,
        customers.first_name,
        customers.last_name,
        customer_orders.first_order_date,
        customer_orders.most_recent_order_date,
        COALESCE(customer_orders.number_of_orders, 0) AS number_of_orders
    FROM customers
    LEFT JOIN customer_orders ON customers.customer_id = customer_orders.customer_id
)

SELECT * FROM final