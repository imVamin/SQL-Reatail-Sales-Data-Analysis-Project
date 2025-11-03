# 🛍️ Retail Sales SQL Project

## 📘 Overview
This project analyzes a retail store’s sales dataset using SQL.  
It involves data cleaning, exploration, and generating insights for business decision-making.  

---

## 🧱 Database Schema

**Table:** `retail_sales`

| Column Name      | Data Type | Description |
|------------------|------------|-------------|
| transactions_id  | INT (PK)   | Unique ID for each transaction |
| sale_date        | DATE       | Date of the sale |
| sale_time        | TIME       | Time of the sale |
| customer_id      | INT        | Unique customer ID |
| gender           | VARCHAR(15) | Gender of the customer |
| age              | INT        | Age of the customer |
| category         | VARCHAR(15) | Product category |
| quantiy          | INT        | Quantity sold |
| price_per_unit   | FLOAT      | Price per unit item |
| cogs             | FLOAT      | Cost of goods sold |
| total_sale       | FLOAT      | Total sale amount per transaction |

---

## 🧹 Data Cleaning

### ✅ Check for Null Values
```sql
SELECT * FROM retail_sales
WHERE 
      transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantiy IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
```

### 🗑️ Remove Null Rows
```sql
DELETE FROM retail_sales
WHERE 
      transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantiy IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
```

---

## 🔍 Data Exploration

### 🧾 Total Number of Transactions
```sql
SELECT COUNT(*) AS total_sales FROM retail_sales;
```

### 👥 Total Number of Customers
```sql
SELECT COUNT(DISTINCT customer_id) AS total_customers FROM retail_sales;
```

### 🛒 Total Number of Product Categories
```sql
SELECT COUNT(DISTINCT category) AS number_of_categories FROM retail_sales;
```

### 📦 List All Unique Categories
```sql
SELECT DISTINCT category FROM retail_sales;
```

---

## 📈 Business Analysis & Insights

### 1️⃣ Sales on a Specific Date
```sql
SELECT * FROM retail_sales
WHERE sale_date = '2022-11-05';
```

### 2️⃣ High Clothing Orders in Nov 2022
```sql
SELECT * FROM retail_sales
WHERE category = 'Clothing'
  AND TO_CHAR(sale_date, 'yyyy-mm') = '2022-11'
  AND quantiy >= 4;
```

### 3️⃣ Total Sales by Category
```sql
SELECT category, SUM(total_sale) AS net_sale, COUNT(*) AS total_orders
FROM retail_sales
GROUP BY category;
```

### 4️⃣ Average Age of Beauty Product Buyers
```sql
SELECT ROUND(AVG(age),2) AS average_age
FROM retail_sales
WHERE category = 'Beauty';
```

### 5️⃣ High-Value Transactions (> 1000)
```sql
SELECT * FROM retail_sales
WHERE total_sale > 1000;
```

### 6️⃣ Transaction Count by Gender and Category
```sql
SELECT category, gender, COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY category, gender;
```

### 7️⃣ Best-Selling Month per Year
```sql
SELECT year, month, avg_sale
FROM (
      SELECT 
         EXTRACT(YEAR FROM sale_date) AS year,
         EXTRACT(MONTH FROM sale_date) AS month,
         AVG(total_sale) AS avg_sale,
         RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date)
                     ORDER BY AVG(total_sale) DESC) AS rank
      FROM retail_sales
      GROUP BY 1, 2
) t1
WHERE rank = 1;
```

### 8️⃣ Top 5 Customers by Total Sales
```sql
SELECT customer_id, SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;
```

### 9️⃣ Unique Customers per Category
```sql
SELECT category, COUNT(DISTINCT customer_id) AS cnt_unique_cs
FROM retail_sales
GROUP BY category;
```

### 🔟 Orders by Shift (Morning / Afternoon / Evening)
```sql
WITH hourly_sale AS (
    SELECT *,
           CASE
               WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
               WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
               ELSE 'Evening'
           END AS shift
    FROM retail_sales
)
SELECT shift, COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift;
```

---

## 📊 Key Findings

- The dataset contains transactions across multiple product categories like **Clothing, Beauty, Electronics**, etc.  
- **Customer segmentation by gender and age** helps identify purchase patterns.  
- **Monthly and category-wise analysis** reveals high-performing product types.  
- **Top customers** can be targeted for loyalty programs.  
- **Shift-wise analysis** helps optimize staffing and promotional campaigns.

---

## 💡 Tools Used

- **PostgreSQL / MySQL / SQL Server**
- **pgAdmin / DBeaver** (for query execution)
- **Excel or Tableau (optional)** for visualization  
