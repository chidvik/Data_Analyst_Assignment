-- Q1 revenue from each sales channel in 2021
SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel;


-- Q2 top 10 customers by total spending
SELECT 
    uid,
    SUM(amount) AS total_spent
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;


-- Q3 monthly revenue, expense, profit and status
WITH revenue AS (
    SELECT 
        strftime('%Y-%m', datetime) AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY month
),
expense AS (
    SELECT 
        strftime('%Y-%m', datetime) AS month,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY month
)
SELECT 
    r.month,
    r.total_revenue,
    COALESCE(e.total_expense, 0) AS total_expense,
    (r.total_revenue - COALESCE(e.total_expense, 0)) AS profit,
    CASE 
        WHEN (r.total_revenue - COALESCE(e.total_expense, 0)) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM revenue r
LEFT JOIN expense e 
    ON r.month = e.month;


-- Q4 most profitable clinic in each city for September 2021
WITH profit_data AS (
    SELECT 
        c.city,
        cs.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinic_sales cs
    JOIN clinics c 
        ON cs.cid = c.cid
    LEFT JOIN expenses e 
        ON cs.cid = e.cid
    WHERE strftime('%Y-%m', cs.datetime) = '2021-09'
    GROUP BY c.city, cs.cid
),
ranked AS (
    SELECT *,
        RANK() OVER (
            PARTITION BY city 
            ORDER BY profit DESC
        ) AS rnk
    FROM profit_data
)
SELECT *
FROM ranked
WHERE rnk = 1;


-- Q5 second least profitable clinic in each state for September 2021
WITH profit_data AS (
    SELECT 
        c.state,
        cs.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinic_sales cs
    JOIN clinics c 
        ON cs.cid = c.cid
    LEFT JOIN expenses e 
        ON cs.cid = e.cid
    WHERE strftime('%Y-%m', cs.datetime) = '2021-09'
    GROUP BY c.state, cs.cid
),
ranked AS (
    SELECT *,
        RANK() OVER (
            PARTITION BY state 
            ORDER BY profit ASC
        ) AS rnk
    FROM profit_data
)
SELECT *
FROM ranked
WHERE rnk = 2;