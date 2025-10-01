# 📊 Task 6 – Sales Trend Analysis Using SQL

## 🎯 Objective
Analyze monthly revenue and order volume using SQL aggregation functions to understand sales trends over time.

---

## 🗃️ Dataset
Table: `online_sales`

| Column       | Type          | Description                         |
|--------------|---------------|-------------------------------------|
| order_id     | INT (PK)      | Unique ID for each order           |
| order_date   | DATE          | Date when the order was placed     |
| amount       | DECIMAL(10,2) | Order amount                       |
| product_id   | INT           | Product identifier                 |

---

## 🛠️ Tools Used
- MySQL (Command Line Client)
- SQL aggregation functions
- `INTO OUTFILE` for exporting CSV files

---

## 📜 Queries Performed

1. **Monthly Revenue & Order Volume** – Total revenue and number of orders per month.
2. **Top 3 Months by Revenue** – Highest revenue months.
3. **Yearly Revenue & Orders** – Revenue and total orders per year.
4. **Monthly Average Order Value** – Average revenue per order each month.
5. **2024 Revenue Analysis** – Monthly revenue and orders for the year 2024.

---

## 📁 Files in Repository

| File | Description |
|------|-------------|
| `sales_trend_analysis.sql` | SQL script with all queries |
| `monthly_revenue.csv` | Monthly revenue and order volume |
| `top_3_months.csv` | Top 3 revenue months |
| `yearly_revenue.csv` | Yearly revenue summary |
| `monthly_avg_order_value.csv` | Monthly average order value |
| `revenue_2024.csv` | Monthly revenue for 2024 |
| `README.md` | Project documentation |

---

## 📈 Key Learnings

- Grouping data by month and year using `YEAR()` and `MONTH()`.
- Calculating totals with `SUM()` and order counts with `COUNT()`.
- Sorting results with `ORDER BY` and filtering with `LIMIT`.
- Exporting query results into `.csv` files using `INTO OUTFILE`.

---

✅ **Author:** Vaishnavi H  
📅 **Date:** 01/10/2025
