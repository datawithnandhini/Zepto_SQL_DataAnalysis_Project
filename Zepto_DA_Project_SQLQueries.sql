drop table if exists zepto;

create table zepto(
sku_id SERIAL primary key,
category varchar(120),
name varchar(150) NOT NULL,
mrp NUMERIC(8, 2),
discountPercent NUMERIC(5, 2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8, 2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

--Data Exploration

--Count of rows
select count(*) from zepto;

--Sample Data
select * from zepto limit 10;

--Null Values
select * from zepto
where name is NULL
or
category is NULL
or
mrp is NULL
or
discountpercent is NULL
or
discountedsellingprice is NULL
or
weightingms is NULL
or
availablequantity is NULL
or
outofstock is NULL
or
quantity is NULL;

--Different Product Categories
select distinct category 
from zepto
order by category;

--Products in stock vs out of stock
select outofstock, count(sku_id)
from zepto 
group by outofstock;

--Product Names present multiple times
select name, count(sku_id) as Number_of_SKUs
from zepto
group by name
having count(sku_id) > 1
order by count(sku_id) desc;

--Data Cleaning
--Products with price = 0
select * from zepto
where mrp = 0 or discountedSellingPrice = 0;

delete from zepto where mrp = 0;

--Convert paise to rupees
update zepto
set mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

select mrp, discountedSellingPrice from zepto;

--Business Questions
--Q1. Find the top 10 best_value products based on the discount percentage.
select distinct name, mrp, discountpercent
from zepto
order by discountpercent desc limit 10;

--Q2. What are the products with High MRP but Out of Stock?
select distinct name, mrp
from zepto
where outofstock = True and mrp > (select avg(mrp) from zepto)
order by mrp desc;

--Q3. Calculate Estimated Revenue for each category.
select category, sum(discountedSellingPrice * availablequantity) as Estimated_Revenue
from zepto
group by category
order by Estimated_Revenue desc;

--Q4. Find all product where MRP is greater than Rs.500 and discount is less than 10%.
select distinct name, mrp, discountPercent
from zepto
where mrp > 500 and discountPercent < 10
order by mrp desc, discountPercent desc;

--Q5. Identify the  top 5 categories offering the highest average discount percentage.
select category, round(avg(discountPercent), 2) as Avg_discount_percentage
from zepto
group by category
order by Avg_discount_percentage desc limit 5;

--Q6. Find the price per gram for products above 100g and sort by best value.
select name, discountedSellingPrice, weightInGms, 
round(discountedSellingPrice::numeric/ weightInGms, 2) as price_per_gram
from zepto
where weightInGms > 100
order by price_per_gram asc;

--Q7. Group the products into categories like Low, Medium, Bulk.
select distinct name, weightInGms,
CASE 
	WHEN weightInGms < 1000 THEN 'Low'
	WHEN weightInGms < 5000 THEN 'Medium'
	ELSE 'Bulk' 
	END AS product_category_by_weight
from zepto;
 
--Q8. What is the Total Inventory Weight Per Category?
select category, sum(availableQuantity * weightInGms) as Total_Inventory_Weight
from zepto
group by category 
order by Total_Inventory_Weight desc;