/*
============================================================
                  PROJECT REQUIREMENTS
============================================================

 Reputable dataset and documented source
 At least two related tables
 Primary and foreign key relationships
 Check for duplicates and missing values
 At least five meaningful analytical queries
 Filtering, sorting and grouping
 Aggregation functions
 JOIN operations
 Subquery or CTE
 Document the purpose of each query
 Record interesting and unexpected findings
 README covering goals, structure and analysis
 Upload project files to GitHub

============================================================
                  PERSONAL OBSERVATIONS
============================================================

Initial expectations:
    I expected physical stores to bring in most of the company's
    gross profit, simply because there are so many more of them.

Interesting discoveries:
    The two top-selling stores were both online. Still, online

    stores accounted for just 2.67% of total gross profit.

Unexpected results:
    On average, each online store brought in nearly three times

    as much gross profit as a physical store. Online sales also

    earned more profit per unit sold.

Questions to explore:
    Would expanding online operations increase profits?

    Why do some product categories sell better in physical stores?



Limitations:

    The comparison includes only two online stores and 213

    physical stores. The data also excludes operating expenses,

    so it doesn't show whether either channel is more profitable

    after costs.



Potential takeaway:

    Physical stores still account for most of the company's gross

    profit. But online stores' higher average gross profit per

    store could make online sales worth exploring further.

============================================================
*/
-- First i wanted to check for duplicates in store_id's just to make sure I didn't count anything twice.  
SELECT
    store_id,
    COUNT(*) AS occurrences
FROM stores
GROUP BY store_id
HAVING COUNT(*) > 1;

-- Checking for missing values in the sales data.

SELECT *
FROM weekly_sales
WHERE store_id IS NULL
OR sku_id IS NULL
OR units_sold IS NULL
OR gross_profit IS NULL
OR week_start_date IS NULL;

------------------------------------------------------------------
-- This query was written to explore the data and determine what I could compare after some digging and thinking 

-- I concluded it would be interesting to compare online stores with brick-and-mortar stores 

-- This query shows that the two top-performing stores are online stores. 

-- I will explore this further and find any other differences 

SELECT
SUM(ws.units_sold) AS total_units_sold,
ws.store_id,
s.store_name,
s.is_online,
ROUND(SUM(ws.gross_profit), 2) AS profit
FROM weekly_sales ws 
JOIN stores s ON ws.store_id = s.store_id
GROUP BY s.store_id  
ORDER BY  total_units_sold DESC, profit DESC;
------------------------------------------------------------------
--  In the next query, I group the stores by location to compare how much profit each location generates. 

-- This helps show whether profitability is concentrated in online stores or distributed across physical locations.

-- The results show that, although online stores generate the most profit when considered individually, 

-- they do not contribute more than half of total profit overall. Looking at the results by location provides a more complete picture than comparing individual stores alone.

-- My next question is: What percentage of total profit comes from online stores? 

-- Answering this will quantify their contribution and provide a useful comparison with profit from other locations.

SELECT COUNT(DISTINCT s.store_id),
s.state,
SUM(ws.units_sold) AS total_units_sold,
ROUND(SUM(ws.gross_profit), 2) AS profit
FROM weekly_sales ws
JOIN stores s ON ws.store_id = s.store_id
GROUP BY s.state
ORDER BY profit DESC;

SELECT COUNT(DISTINCT s.store_id),
s.state,
SUM(ws.units_sold) AS total_units_sold,
ROUND(SUM(ws.gross_profit), 2) AS profit
FROM weekly_sales ws
JOIN stores s ON ws.store_id = s.store_id
WHERE s.is_online = 1
GROUP BY s.state
ORDER BY profit DESC;

------------------------------------------------------------------
-- To approach this question, I first considered how to compare profit across store types.

-- I compare combined online gross profit with the company total from the subquery.

SELECT COUNT(DISTINCT s.store_id) AS total_stores,
ROUND(SUM(ws.gross_profit), 2) AS profit
FROM weekly_sales ws
JOIN stores s ON ws.store_id = s.store_id
ORDER BY profit DESC;

-- Total profit = $2,372,536.26

SELECT COUNT(DISTINCT s.store_id) AS total_stores,
ROUND(SUM(ws.gross_profit), 2) AS profit
FROM weekly_sales ws
JOIN stores s ON ws.store_id = s.store_id
WHERE s.is_online = 1
ORDER BY profit DESC;

-- Total online profit = $63,439.19

SELECT
  ROUND(SUM(ws.gross_profit) * 100.0 / (
        SELECT SUM(gross_profit)
        FROM weekly_sales), 2 ) AS profit_percentage
FROM stores s
JOIN weekly_sales ws ON s.store_id = ws.store_id
WHERE s.is_online =1;

---------------------------------------------------------------

-- Compare average gross profit per store between
-- online and brick-and-mortar locations.

SELECT
  CASE
    WHEN s.is_online = 1 THEN 'Online'
    WHEN s.is_online = 0 THEN 'Brick-and-Mortar'
    END AS store_type,
    COUNT(DISTINCT s.store_id) AS total_stores,
    ROUND(SUM(ws.gross_profit), 2) AS total_profit,
    ROUND(
        SUM(ws.gross_profit) * 1.0 /
        COUNT(DISTINCT s.store_id), 2
    ) AS avg_profit_per_store
FROM weekly_sales ws
JOIN stores s ON ws.store_id = s.store_id
GROUP BY s.is_online
ORDER BY avg_profit_per_store DESC;

---------------------------------------------------------------

-- What product categories sell the most units
-- online compared to brick-and-mortar stores?

SELECT
    CASE
        WHEN s.is_online = 1 THEN 'Online'
        ELSE 'Brick-and-Mortar'
    END AS store_type,
    p.category,
    SUM(ws.units_sold) AS total_units_sold,
    ROUND(SUM(ws.gross_profit), 2) AS total_profit
FROM weekly_sales ws
JOIN stores s ON ws.store_id = s.store_id
JOIN products p ON ws.sku_id = p.sku_id
GROUP BY s.is_online, p.category
ORDER BY store_type, total_units_sold DESC;

---------------------------------------------------------------

-- Do online stores generate more gross profit
-- per unit sold than brick-and-mortar stores?

SELECT
    CASE
    WHEN s.is_online = 1 THEN 'Online'
    ELSE 'Brick-and-Mortar'
    END AS store_type,
    SUM(ws.units_sold) AS total_units_sold,
    ROUND(SUM(ws.gross_profit), 2) AS total_profit,
    ROUND(SUM(ws.gross_profit) /
        SUM(ws.units_sold), 2) AS profit_per_unit
FROM weekly_sales ws
JOIN stores s ON ws.store_id = s.store_id
GROUP BY s.is_online
ORDER BY profit_per_unit DESC;
