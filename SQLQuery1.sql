--overview Data--
Select * FROM restaurant_orders


--what are te details of  Catherine Thompson's order ?--
SELECT * FROM restaurant_orders where Customer_Name='Catherine Thompson'

 --what is food_item? --
Select distinct Food_Item FROM restaurant_orders 
--NUMBER Customer order to category main--
Select Count(*) AS number_of_main FROM restaurant_orders WHERE Category='Main'

--NUMBER Customer order to category Dessert--
Select Count(*) AS number_of_Dessert FROM restaurant_orders WHERE Category='Dessert'


--NUMBER Customer order to category Starter--
Select Count(*) AS number_of_Starter FROM restaurant_orders WHERE Category='Starter'

--what is total quantity for each food item?--
SELECT Food_Item , SUM(Quantity) AS total_quantity
FROM restaurant_orders
GROUP BY Food_Item
ORDER BY total_quantity DESC

--what is total quantity for each category?--
SELECT Category , SUM(Quantity) AS total_quantity
FROM restaurant_orders
GROUP BY Category
ORDER BY total_quantity DESC


--what is the famous food item?--
SELECT TOP 1 Food_Item, COUNT(*) AS count_food
FROM restaurant_orders
GROUP BY food_Item
ORDER BY count_food DESC;

 --what is the famous Category?--
SELECT  TOP 1 Category, COUNT(*) AS count_Category
FROM restaurant_orders
GROUP BY Category
ORDER BY count_Category Desc;

--what is total price for method?--
select Payment_Method ,sum(Price) As total_price FROM restaurant_orders GROUP BY Payment_Method Order by total_price DESC