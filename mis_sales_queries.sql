-- MIS Sales Dashboard — example SQL queries
-- Author: Mohammed Hashim (Data Analyst, Dubai)
--
-- IMPORTANT: These are EXAMPLE queries showing how the tables in
-- MIS_Sales_Report_Mohammed_Hashim.xlsx would be produced in SQL,
-- assuming the "Raw Sales Data" sheet is loaded into a table called
-- sales_transactions with columns:
--   transaction_id, month, region, category, sales_rep, channel,
--   units_sold, unit_price_aed, revenue_aed, cost_aed,
--   gross_profit_aed, target_aed
-- They were not executed on company data. Standard SQL syntax;
-- minor adjustments may be needed per database (PostgreSQL / MySQL /
-- SQL Server).

-- 1) Headline KPIs (full year)
--    Note: margin is WEIGHTED (total profit / total revenue),
--    not an average of row-level margin percentages.
SELECT
    COUNT(*)                                   AS transactions,
    SUM(units_sold)                            AS total_units,
    SUM(revenue_aed)                           AS total_revenue_aed,
    SUM(target_aed)                            AS total_target_aed,
    ROUND(100.0 * SUM(revenue_aed) / SUM(target_aed), 1)
                                               AS achievement_pct,
    SUM(gross_profit_aed)                      AS gross_profit_aed,
    ROUND(100.0 * SUM(gross_profit_aed) / SUM(revenue_aed), 1)
                                               AS gross_margin_pct,
    ROUND(AVG(revenue_aed), 0)                 AS avg_deal_size_aed
FROM sales_transactions;

-- 2) Monthly revenue trend vs target (MIS Dashboard trend table)
SELECT
    month,
    SUM(revenue_aed)                           AS revenue_aed,
    SUM(cost_aed)                              AS cost_aed,
    SUM(gross_profit_aed)                      AS gross_profit_aed,
    ROUND(100.0 * SUM(gross_profit_aed) / SUM(revenue_aed), 1)
                                               AS margin_pct,
    SUM(units_sold)                            AS units_sold,
    COUNT(*)                                   AS transactions,
    SUM(target_aed)                            AS target_aed,
    ROUND(100.0 * SUM(revenue_aed) / SUM(target_aed), 1)
                                               AS achievement_pct
FROM sales_transactions
GROUP BY month
ORDER BY CASE month
    WHEN 'Jan' THEN 1 WHEN 'Feb' THEN 2 WHEN 'Mar' THEN 3
    WHEN 'Apr' THEN 4 WHEN 'May' THEN 5 WHEN 'Jun' THEN 6
    WHEN 'Jul' THEN 7 WHEN 'Aug' THEN 8 WHEN 'Sep' THEN 9
    WHEN 'Oct' THEN 10 WHEN 'Nov' THEN 11 WHEN 'Dec' THEN 12
END;

-- 3) Revenue by region (with share of total)
SELECT
    region,
    SUM(revenue_aed)                           AS revenue_aed,
    ROUND(100.0 * SUM(revenue_aed)
          / SUM(SUM(revenue_aed)) OVER (), 1)  AS share_pct,
    SUM(units_sold)                            AS units_sold,
    SUM(gross_profit_aed)                      AS gross_profit_aed,
    ROUND(100.0 * SUM(gross_profit_aed) / SUM(revenue_aed), 1)
                                               AS margin_pct
FROM sales_transactions
GROUP BY region
ORDER BY revenue_aed DESC;

-- 4) Revenue by category
SELECT
    category,
    COUNT(*)                                   AS transactions,
    SUM(revenue_aed)                           AS revenue_aed,
    SUM(units_sold)                            AS units_sold,
    ROUND(100.0 * SUM(gross_profit_aed) / SUM(revenue_aed), 1)
                                               AS margin_pct
FROM sales_transactions
GROUP BY category
ORDER BY revenue_aed DESC;

-- 5) Sales rep scorecard (Rep Performance sheet)
SELECT
    sales_rep,
    SUM(revenue_aed)                           AS total_revenue_aed,
    SUM(units_sold)                            AS units_sold,
    COUNT(*)                                   AS transactions,
    ROUND(SUM(revenue_aed) / COUNT(*), 0)      AS avg_deal_size_aed,
    SUM(gross_profit_aed)                      AS gross_profit_aed,
    ROUND(100.0 * SUM(gross_profit_aed) / SUM(revenue_aed), 1)
                                               AS margin_pct,
    RANK() OVER (ORDER BY SUM(revenue_aed) DESC) AS revenue_rank
FROM sales_transactions
GROUP BY sales_rep
ORDER BY total_revenue_aed DESC;

-- 6) Revenue by channel
SELECT
    channel,
    COUNT(*)                                   AS transactions,
    SUM(revenue_aed)                           AS revenue_aed,
    ROUND(100.0 * SUM(gross_profit_aed) / SUM(revenue_aed), 1)
                                               AS margin_pct
FROM sales_transactions
GROUP BY channel
ORDER BY revenue_aed DESC;

-- 7) Months that missed target (exception report for management)
SELECT
    month,
    SUM(revenue_aed)                           AS revenue_aed,
    SUM(target_aed)                            AS target_aed,
    ROUND(100.0 * SUM(revenue_aed) / SUM(target_aed), 1)
                                               AS achievement_pct
FROM sales_transactions
GROUP BY month
HAVING SUM(revenue_aed) < SUM(target_aed)
ORDER BY achievement_pct ASC;
