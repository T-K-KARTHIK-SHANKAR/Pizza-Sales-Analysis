CREATE TABLE pizza_sales (
    pizza_id INT,
	order_id INT,
	pizza_name_id VARCHAR(50),
	quantity INT,
	order_date DATE,
	order_time TIME,
	unit_pri
);

SELECT * FROM pizza_sales;

-- Total Revenue from all orders
SELECT SUM(total_price) AS Total_Revenue
FROM pizza_sales;

--Average Revenue
SELECT SUM(total_price)/COUNT(DISTINCT order_id) AS Average_Revenue
FROM pizza_sales;

--Total pizzas sold
SELECT SUM(quantity) AS total_pizzas_sold
FROM pizza_sales;

--Total orders placed
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales;

--Average pizzas sold per order
SELECT ROUND(SUM(quantity)/COUNT(DISTINCT order_id),2) AS average_pizzas_sold
FROM pizza_sales;

--Daily trends for total orders
SELECT TO_CHAR(order_date,'FMDay') AS order_day,COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY order_day;

--Hourly trends for total orders
SELECT DATE_PART('hour',order_time) AS order_hours,COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY order_hours
ORDER BY order_hours;

--Sales by pizza category
SELECT pizza_category,SUM(total_price)*100/(SELECT SUM(total_price) FROM pizza_sales) AS total_sales_percentage
FROM pizza_sales
GROUP BY pizza_category;

SELECT pizza_category,SUM(total_price)*100/(SELECT SUM(total_price) FROM pizza_sales WHERE DATE_PART('month',order_date)=1) AS total_sales_percentage
FROM pizza_sales
WHERE DATE_PART('month',order_date)=1
GROUP BY pizza_category;

--Sales by pizza size
SELECT pizza_size,CAST(SUM(total_price)*100/(SELECT SUM(total_price) FROM pizza_sales) AS DECIMAL(10,2)) AS total_sales_percentage
FROM pizza_sales
GROUP BY pizza_size
ORDER BY total_sales_percentage DESC;

SELECT pizza_size,CAST(SUM(total_price)*100/(SELECT SUM(total_price) FROM pizza_sales WHERE DATE_PART('quarter',order_date)=1) AS DECIMAL(10,2)) AS total_sales_percentage
FROM pizza_sales
WHERE DATE_PART('quarter',order_date)=1
GROUP BY pizza_size
ORDER BY total_sales_percentage DESC;

--Total pizzas sold in each category
SELECT pizza_category,SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY total_pizzas_sold DESC;

--Top 5 best sellers by Total pizzas sold
SELECT pizza_name,SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizzas_Sold DESC
LIMIT 5;

--5 worst sellers by Total pizzas sold
SELECT pizza_name,SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizzas_Sold 
LIMIT 5;

SELECT pizza_name,SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
WHERE DATE_PART('month',order_date)=11
GROUP BY pizza_name
ORDER BY Total_Pizzas_Sold 
LIMIT 5;

