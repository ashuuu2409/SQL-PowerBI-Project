 
 🍕 Pizza Sales Analysis — SQL & Power BI  

📌 Project Overview  
This project is an end-to-end data analysis case study using SQL and Power BI.  
The goal is to analyze pizza sales data, uncover business insights, and build an interactive dashboard for decision-making.  

It showcases skills in:  
- Data Cleaning & Transformation (SQL + Power Query)  
- Business Metrics Calculation (SQL + DAX)  
- Dashboard Design in Power BI  
- Storytelling with Data  

---

 🛠️ Tools & Technologies  
- SQL Server → Data extraction, cleaning, and analysis  
- Excel→ Raw dataset source  
- Power BI → Data modeling, DAX, and dashboard building  

---

📂 Dataset  
The dataset (`pizza_sales_excel_file.xlsx`) contains detailed order information:  

- `order_id` → Unique order identifier  
- `order_date` → Date of the order  
- `order_time` → Time of the order  
- `pizza_name_id` → Pizza identifier  
- `pizza_category` → Pizza category (Classic, Supreme, Veggie, etc.)  
- `pizza_size` → Size of the pizza (S, M, L, XL, XXL)  
- `quantity` → Number of pizzas ordered  
- `total_price` → Total revenue from the order  

---

 🧑‍💻 SQL Analysis  

SQL was used for data exploration and KPI calculations before visualization.  

 🔹 Example SQL Queries  

1. Total Revenue
```sql
SELECT SUM(total_price) AS Total_Revenue
FROM pizza_sales;

2. Total Pizzas Sold

SELECT SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales;

3. Daily Trend of Orders

SELECT order_date, COUNT(order_id) AS Total_Orders
FROM pizza_sales
GROUP BY order_date
ORDER BY order_date;

4. Top 5 Best-Selling Pizzas

SELECT pizza_name_id, SUM(quantity) AS Total_Quantity
FROM pizza_sales
GROUP BY pizza_name_id
ORDER BY Total_Quantity DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;




📊 Power BI Dashboard

The SQL results were integrated into Power BI to create an interactive dashboard.

🔹 Dashboard Features

KPIs → Total Revenue, Total Orders, Total Pizzas Sold, Average Order Value

Sales by Category → Breakdown of revenue across pizza categories

Top 5 & Bottom 5 Pizzas → Best and worst performing pizzas

Sales by Size → Contribution of different pizza sizes

Daily/Monthly Trend → Line chart of sales trend

Interactive Filters → By category, size, and date

🔹 Insights from Dashboard

Classic pizzas generated the highest revenue share.

Large size pizzas were the most ordered.

Seasonal patterns were visible, suggesting opportunities for promotions.

A small group of premium pizzas contributed significantly to revenue.

🎯 Learning Outcomes

Writing SQL queries for KPI analysis.

Data cleaning and modeling in Power BI.

Creating interactive dashboards with DAX measures.

Translating raw sales data into business insights.

🚀 Future Improvements

Automate refresh using Power BI Service + SQL Server connection.

Add forecasting features for demand prediction.

Build customer segmentation analysis for targeted marketing.



