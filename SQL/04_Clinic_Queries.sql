USE clinic;

-- Q1: Find the revenue we got from each sales channel in a given year (use 2021)
SELECT sales_channel, SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- Q2: Find top 10 the most valuable customers for a given year (use 2021)
SELECT uid, SUM(amount) AS total_value
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid
ORDER BY total_value DESC
LIMIT 10;

-- Q3: Find month wise revenue, expense, profit, status (profitable / not-profitable) for a given year (use 2021)
SELECT 
    r.month,
    r.revenue,
    COALESCE(e.expense, 0) AS expense,
    (r.revenue - COALESCE(e.expense, 0)) AS profit,
    CASE WHEN (r.revenue - COALESCE(e.expense, 0)) > 0 THEN 'profitable' ELSE 'not-profitable' END AS status
FROM (
    SELECT MONTH(datetime) AS month, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY month
) r
LEFT JOIN (
    SELECT MONTH(datetime) AS month, SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY month
) e ON r.month = e.month
ORDER BY r.month;

-- Q4: For each city find the most profitable clinic for a given month (use September 2021)
WITH clinic_profit AS (
    SELECT 
        c.city,
        cs.cid,
        (SUM(cs.amount) - COALESCE(SUM(e.amount), 0)) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid AND MONTH(cs.datetime) = MONTH(e.datetime) AND YEAR(cs.datetime) = YEAR(e.datetime)
    WHERE MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
    GROUP BY c.city, cs.cid
),
ranked AS (
    SELECT city, cid, profit,
           RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM clinic_profit
)
SELECT city, cid, profit
FROM ranked
WHERE rnk = 1;

-- Q5: For each state find the second least profitable clinic for a given month (use September 2021)
WITH clinic_profit AS (
    SELECT 
        c.state,
        cs.cid,
        (SUM(cs.amount) - COALESCE(SUM(e.amount), 0)) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid AND MONTH(cs.datetime) = MONTH(e.datetime) AND YEAR(cs.datetime) = YEAR(e.datetime)
    WHERE MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
    GROUP BY c.state, cs.cid
),
ranked AS (
    SELECT state, cid, profit,
           RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM clinic_profit
)
SELECT state, cid, profit
FROM ranked
WHERE rnk = 2;
