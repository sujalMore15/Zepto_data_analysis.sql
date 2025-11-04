drop table if exists zepto;

CREATE TABLE zepto (
    sku_id SERIAL PRIMARY KEY,
    category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    MRP NUMERIC(8 , 2 ),
    DiscountPercent NUMERIC(5 , 2 ),
    AvailableQuantity INTEGER,
    DiscountSellingPrice NUMERIC(8 , 2 ),
    WeightInGrams INTEGER,
    OutOfStock BOOLEAN DEFAULT FALSE,
    Quantity INTEGER
);
use zepto;
 -- data exploration
SELECT * FROM zepto_v2;
-- ROWS
select count(*) FROM zepto_v2;
-- sample data
select * FROM zepto_v2
LIMIT 10;

-- Null Values
select * from zepto_v2
where Category Is Null
OR
name Is Null
OR
mrp Is Null
OR
discountPercent Is Null
OR
availableQuantity Is Null
OR
discountedSellingPrice Is Null
OR
weightInGms Is Null
OR
outOfStock Is Null
OR
quantity Is Null 
;

-- Different types of categories 
select distinct Category
from zepto_v2
order by Category;

-- producty quantity vs quantity
select outOfStock, count(quantity)
from zepto_v2
group by outOfStock;

-- name which were present multiple times
select name ,count(mrp) as priceofproduct
from zepto_v2
group by name
having count(mrp) > 1
order by count(mrp)DESC;

-- DATA cleaning 
-- product with 0 price
 select * from zepto_v2
 where mrp= 0 or discountedSellingPrice = 0;
 
delete from zepto_v2
where mrp = 0;
 
 SELECT * FROM zepto.zepto_v2;
 
 -- convert mrp (rupees)
UPDATE zepto_v2 
SET 
mrp = mrp
;
SELECT 
    *
FROM
    zepto.zepto_v2;
    
-- Category PRESENT multiple times 
SELECT 
    name, 
    COUNT(Category) AS "Number of SKUs"
FROM zepto
GROUP BY name
HAVING COUNT(Category) > 1
ORDER BY COUNT(Category) DESC;

select * from zepto_v2;

-- Q1. Find the top 10 best-value products based on the discount percentage.
select distinct
name,MRP,DiscountPercent
from zepto_v2
order by discountPercent DESC
limit 10;


-- Q2. What are the products with High MRP but Out of Stock.
-- FALSE
select distinct 
name ,
mrp,
Category,
outOfStock
from zepto_v2
where outOfStock= FALSE
order by mrp DESC;

-- TRUE 
SELECT 
    name, category, MRP, Outofstock
FROM
    zepto_v2
WHERE
    Outofstock = TRUE
ORDER BY MRP DESC;



-- Q3. Calculate Estimated Revenue for each category.
select * from zepto_v2;
select 
Category,
sum(discountedSellingPrice*availableQuantity) as EstimatedRevenue 
from zepto_v2
group by Category
order by EstimatedRevenue DESC;



-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT * FROM zepto_v2;
select 
name ,
Category,
discountedSellingPrice,
mrp
from zepto_v2
where mrp> 500
and discountPercent > 10 ;


-- Q5. Identify the top 5 categories offering the highest average discount percentage.
select * from zepto_v2;
SELECT 
    category, AVG(Discountpercent) AS Avg_Discount
FROM
    zepto_v2
GROUP BY category
ORDER BY Avg_Discount DESC
LIMIT 5;
-- Q6. Find the price per gram for products above 100g and sort by best value.
select * from zepto_v2;
SELECT 
    name,
    Category,
discountedSellingPrice,
    weightInGms,
    (discountedSellingPrice / weightInGms) AS Price_per_Gram
FROM zepto_v2
WHERE weightInGms > 100
ORDER BY Price_per_Gram ASC;

-- Q7. Group the products into categories like Low, Medium, Bulk.
SELECT 
    name,
    Category,
    weightInGms,
    CASE
        WHEN weightInGms < 500 THEN 'Low'
        WHEN weightInGms BETWEEN 500 AND 1000 THEN 'Medium'
        ELSE 'Bulk'
    END AS Weight_Category
FROM zepto_v2;



-- Q8. What is the Total Inventory Weight Per Category.

SELECT 
    Category,
    SUM(weightInGms * Quantity) AS Total_Inventory_Weight
FROM zepto_v2
GROUP BY Category
ORDER BY Total_Inventory_Weight DESC;
