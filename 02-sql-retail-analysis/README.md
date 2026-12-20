# Retail Store Sales & Customer Retention Analysis (SQL)

A relational database and SQL analysis project modeling a retail store's **customers**, **products**, and **orders** to measure revenue, customer value, and repeat buying behavior.

## Database Schema
- **`customers`** (`customer_id`, `customer_name`, `city`, `signup_date`)
- **`products`** (`product_id`, `product_name`, `category`, `unit_price`)
- **`orders`** (`order_id`, `customer_id`, `product_id`, `order_date`, `quantity`)

## Analysis Queries Included (`analysis_queries.sql`)
1. **Total Revenue & Total Orders** — High-level sales KPIs using `COUNT(DISTINCT)` and `JOIN`
2. **Revenue by Product Category** — Units sold and revenue ranked by category
3. **Top Customers by Spend** — Identifies highest-value customers and their cities
4. **Repeat Customers (Retention Check)** — Filters customers with more than one order using `HAVING`
5. **Revenue by City** — Geographic sales breakdown
6. **Average Order Value (AOV)** — Calculated using a Common Table Expression (`WITH` clause)
7. **Running Total of Revenue** — Cumulative revenue over time using a window function (`SUM() OVER`)

## SQL Concepts Used
- Primary & Foreign Keys (`CREATE TABLE`, `INSERT INTO`)
- `INNER JOIN`, `GROUP BY`, `HAVING`, `ORDER BY`
- CTEs (`WITH`) and Window Functions (`OVER (ORDER BY ...)`)

## How to Run
Compatible with **SQLite**, **PostgreSQL**, or **MySQL**:
1. Run `schema_and_data.sql` to create the tables and load sample records.
2. Run the queries in `analysis_queries.sql` individually or as a script.

```bash
sqlite3 retail.db < schema_and_data.sql
sqlite3 -header -column retail.db < analysis_queries.sql
```
