## Data Analyst Internship – Task 3

This project fulfills **Task 3: SQL for Data Analysis** . It delivers a reusable e-commerce dataset plus end-to-end analytical SQL that demonstrates filtering, joins (inner/left/right), subqueries, aggregates, views, window functions, and indexing.

### Deliverables
- `sql/ecommerce_analysis.sql` – one-stop script that creates the `Ecommerce_SQL_Database`, seeds sample data, defines reusable views, indexes, and showcases 11 analysis-ready queries.
- Instructions (below) to execute the script and capture output screenshots for submission.

### How to Run
1. **Choose a database engine** – script is written in portable SQL and works on SQLite 3.25+, PostgreSQL 12+, or MySQL 8+.  
2. **Create database & load objects**  
   - SQLite: `sqlite3 ecommerce.db < sql/ecommerce_analysis.sql`  
   - PostgreSQL: `psql -f sql/ecommerce_analysis.sql postgres`  
   - MySQL: `mysql -u root -p < sql/ecommerce_analysis.sql`
3. **Execute analysis queries** – rerun the file (or copy sections) to produce result sets. Capture screenshots of each output table for the final report.
4. **Optional** – Explore/modify the script by tweaking inserts, adding new KPIs, or turning the views into BI datasets.

> **Right JOIN note:** SQLite lacks `RIGHT JOIN`. The script includes the ANSI query for engines that support it; if you stay on SQLite, simply swap table order and use `LEFT JOIN`.

### Business Questions Covered
1. Shipped order leaderboard (`WHERE`, `ORDER BY`).  
2. Revenue concentration by shipping state (`GROUP BY`, `HAVING`).  
3. Inner joins to reconcile itemized revenue vs. order headers.  
4. Customers without purchases via `LEFT JOIN`.  
5. Gold-tier customers with or without orders using `RIGHT JOIN`.  
6. Product ratings beating their category averages (scalar subquery).  
7. Rolling revenue using `SUM() OVER`.  
8. Category KPI view `vw_category_sales_summary`.  
9. Customer lifetime value view `vw_customer_lifetime_value`.  
10. Consumer-ready selects from both views.  
11. Inventory-at-risk diagnostic using subqueries + `CASE`.  
12. Supporting indexes for faster slices (`orders`, `order_items`, `payments`).

### Expected Insights
- **Top state by revenue**: CA dominates thanks to repeat purchases from loyalty-tier customers.  
- **Category performance**: `vw_category_sales_summary` surfaces Electronics > Home Office > Sports in gross revenue.  
- **At-risk inventory**: Products like `Insulated Water Bottle` move fast and may need replenishment when stock falls under two 30-day run-rates.  
- **Customer gaps**: `Jia Li` currently has zero orders; nurture campaigns can target similar Bronze-tier leads.

### Next Steps
- Refresh the sample data with actual internship dataset exports if available.  
- Extend the script with stored procedures or dbt models for production readiness.  
- Join the SQL outputs to BI tools (Power BI/Tableau) for dashboard screenshots.

Capture console screenshots for every required query, package them with this repository, and submit per internship instructions.

