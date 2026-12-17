
(Data Cleaning & Business KPIs)

• Purpose: Before analyzing trends, an analyst must verify data quality and establish baseline business metrics.
• Data Hygiene (Queries 1–9): You checked for missing values (IS NULL), duplicate primary keys (HAVING COUNT(*) > 1), and date boundaries (MIN/MAX) to ensure reliable reporting.
• Revenue & Loss Tracking (Queries 15–22): Instead of just summing total sales, you separated Delivered revenue from lost revenue (Cancelled and Returned) and calculated exact cancellation and return rates per category.
• Product Benchmarking (Queries 23–26): Using subqueries and correlated subqueries, you identified products outperforming their specific category's average price—a common pricing-strategy task.

2. 02_customer_and_time_series_analysis.sql (Behavioral & Trend Analytics)

• Purpose: This file shifts from what happened to how customers behave and how revenue changes over time.
• Customer Segmentation & Retention (Queries 31–33, 38, 41–44): You grouped customers into spending tiers (CASE and NTILE(4)), measured time-to-first-purchase (DATEDIFF), tracked average repeat purchase intervals (LAG), and flagged churn risk (customers inactive for 90+ days).
• Time-Series & Growth Metrics (Queries 30, 36–37): You built side-by-side Year-over-Year (YoY) comparisons, Month-over-Month (MoM) growth percentages, and 3-month moving averages to smooth out seasonal spikes.
• Market Basket Analysis (Query 45): Using a self-join (a.product_id < b.product_id), you identified items frequently bought together in the same cart—the exact logic used for e-commerce cross-selling recommendations.

3. 03_database_objects_and_joins.sql (Database Engineering & Optimization)

• Purpose: Beyond writing one-off reports, data analysts often prepare reusable tables, optimize slow queries, and combine data across multiple tables.

• Reporting Automation (Queries 46–47): Creating VIEWs (monthly_sales, customer_summary) shows you know how to save complex aggregations as virtual tables for downstream BI tools like Power BI or Tableau.
• Query Optimization (Query 48): Adding an index on order_date demonstrates awareness of database performance when filtering large datasets.
• Schema & Data Manipulation (Queries 49–50): Safely updating table structures (ALTER TABLE, UPDATE) and using TEMPORARY TABLEs prove you can enrich raw data without breaking production tables.
• Relational Modeling (Queries 51–54): Demonstrating INNER, LEFT, RIGHT, and a MySQL FULL OUTER JOIN workaround (UNION) proves you can merge normalized tables cleanly.




  
