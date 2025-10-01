--Monthly Revenue and Order Volume
(
  SELECT 'year','month','monthly_revenue','total_orders'
  UNION ALL
  SELECT * FROM (
      SELECT 
          YEAR(order_date),
          MONTH(order_date),
          SUM(amount),
          COUNT(DISTINCT order_id)
      FROM 
          online_sales
      GROUP BY 
          YEAR(order_date), MONTH(order_date)
      ORDER BY 
          YEAR(order_date), MONTH(order_date)
  ) AS sub
)
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/monthly_revenue.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n';

-- Top 3 Months by Revenue
(
  SELECT 'year','month','monthly_revenue'
  UNION ALL
  SELECT * FROM (
      SELECT 
          YEAR(order_date),
          MONTH(order_date),
          SUM(amount)
      FROM 
          online_sales
      GROUP BY 
          YEAR(order_date), MONTH(order_date)
      ORDER BY 
          SUM(amount) DESC
      LIMIT 3
  ) AS sub
)
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/top_3_months.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n';


-- Yearly Revenue and Total Orders
(
  SELECT 'year','yearly_revenue','total_orders'
  UNION ALL
  SELECT * FROM (
      SELECT 
          YEAR(order_date),
          SUM(amount),
          COUNT(DISTINCT order_id)
      FROM 
          online_sales
      GROUP BY 
          YEAR(order_date)
      ORDER BY 
          YEAR(order_date)
  ) AS sub
)
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/yearly_revenue.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n';


-- Monthly Average Order Value
(
  SELECT 'year','month','avg_order_value'
  UNION ALL
  SELECT * FROM (
      SELECT 
          YEAR(order_date),
          MONTH(order_date),
          ROUND(SUM(amount) / COUNT(DISTINCT order_id), 2)
      FROM 
          online_sales
      GROUP BY 
          YEAR(order_date), MONTH(order_date)
      ORDER BY 
          YEAR(order_date), MONTH(order_date)
  ) AS sub
)
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/monthly_avg_order_value.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n';


-- Total Revenue and Orders for 2024
(
  SELECT 'month','revenue_2024','total_orders_2024'
  UNION ALL
  SELECT * FROM (
      SELECT 
          MONTH(order_date),
          SUM(amount),
          COUNT(DISTINCT order_id)
      FROM 
          online_sales
      WHERE 
          YEAR(order_date) = 2024
      GROUP BY 
          MONTH(order_date)
      ORDER BY 
          MONTH(order_date)
  ) AS sub
)
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/revenue_2024.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n';
