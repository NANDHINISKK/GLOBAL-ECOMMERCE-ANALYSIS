USE ecommerce_sale;
SELECT * FROM global_ecommerce_sales;

-- CHECK DATATYPE
DESCRIBE global_ecommerce_sales;

-- CHECK FOR MISSING VALUES

-- 1.CHECKING ANY NULL VALUES IN CUSTOMER NAME COLUMN
SELECT * FROM global_ecommerce_sales
WHERE customer_Name=NULL;

-- 2.CHECK MISSING VALUES IN SALES AND PROFIT COLUMN
SELECT * FROM global_ecommerce_sales
WHERE Total_sales IS NULL OR profit IS NULL;

-- REMOVE OR FILTER BAD DATA
SELECT * FROM global_ecommerce_sales
WHERE Total_sales IS NOT NULL OR profit IS NOT NULL;

-- CHECK DUPLICATES
-- 1.identifying duplicates
SELECT Order_ID,COUNT(*) FROM global_ecommerce_sales
GROUP BY Order_ID
HAVING COUNT(*)>1;

-- 2.view duplicate rows
SELECT * FROM global_ecommerce_sales
WHERE Order_ID IN(
                  SELECT Order_ID
                  FROM global_ecommerce_sales
                  GROUP BY Order_ID
                  HAVING COUNT(*)>1
                  );
                  
-- CREATE CLEANED TABLE
CREATE TABLE global_ecommerce_sale AS
SELECT
      Order_ID,
      Order_Date,
      Customer_Name,
      Customer_Segment,
      Country,
      Region,
      Product_Category,
      Product_Name,
      Quantity,
      Unit_Price,
      Discount_Percent,
      Total_Sales,
      Shipping_Cost,
      Profit,
      Payment_Method,
      -- new column
      (Total_Sales-Profit) AS Cost
FROM(
     SELECT * ,
            ROW_NUMBER()OVER(PARTITION BY Order_ID ORDER BY Order_Date) AS rn
	 FROM global_ecommerce_sales
     WHERE Total_Sales IS NOT NULL AND Profit IS NOT NULL) t
WHERE rn = 1;
      
SELECT * FROM global_ecommerce_sale;
