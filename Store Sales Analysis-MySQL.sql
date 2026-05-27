#create database shahla_project;
use shahla_project;
drop table if exists store_sales;
create table store_sales(
                      id int PRIMARY KEY, 	
                     order_date date,	
                      customer_name	char(255),
                      customer_gender	char(255),
                      customer_age	int,
                      product char(255),
                      category	char(255),
                      season char(255),	
                      actual_price	float,
                      discount_applied	int,
                      price	float,
                      customer_sentiments char(255),	
                      Previous_sales int);
select * from store_sales;
select count(*) from store_sales;


##DATA CLEANING##

select * from store_sales
where
     id	is null
     or
     order_date	is null
     or
     customer_name	is null
     or
     customer_gender is null
     or
     customer_age is null
     or
     product is null
     or
     category is null
     or
     season	is null
     or
     actual_price	is null
     or
     discount_applied	is null
     or
     price	is null
     or
     customer_sentiments  is null
     or
     Previous_sales is null;

 ##DATA EXPLORATION##
 
 
 describe store_sales;
 select * from store_sales
 LIMIT 10;
 
 select count(*) as total_records from store_sales;
 select
     count(*) - count(customer_name) as missing_customer_name,
     count(*) - count(product) as missing_product,
     count(*) - count(price) as missing_price  from store_sales;

select count(distinct category) as total_categories from store_sales;
select count(distinct product) as total_products from store_sales;
select count(distinct customer_name) as total_unique_customers from store_sales;
select category, count(distinct product) as unique_products from store_sales group by category;

#QUESTIONS & ANSWERS

#Q1.What is the total number of records in the database?
     select count(*) as total_records from store_sales;
#Ans:There  are 5000 number of records in the dataset

#Q2.What is the price range and the average price?
    select 
          min(price) as minimum_price,
          max(price) as maximum_price,
          avg(price) as average_price
	from store_sales;
#ANS:The price ranges from 4.928 to 1799.89 and the average price is 274.7504282599992

#Q3.What is the age distribution of customers?
     select 
           min(customer_age) as minimum_age,
           max(customer_age) as maximum_age,
           avg(customer_age) as average_age
	 from store_sales;
#ANS: The age of the customers ranges from 18 to 75 and the average age of customers is 34.9250

#Q4.What is the distribution of customers by gender?

     select customer_gender,count(*) as total_customers
     from store_sales
     group by customer_gender;
#ANS:There are 2496 male customers and 2504 female customers.

#Q5.Which product category has the highest number of sales?
     select category,count(*) as total_orders
     from store_sales
     group by category
     order by total_orders desc;
#ANS:Electronics has the highest number of sales.

#Q6.What is the total revenue generated?

     select sum(price) as total_revenue
     from store_sales;
#ANS:The total revenue is 1373752.1412999958

#Q7.Which category generates the highest revenue?
   select category,sum(price) as total_sales
   from store_sales
   group by category
   order by total_sales desc;
#ANS:Electronics  category generates the highest revenue.The revenue is 1103023.8170999994.

#Q8.What are the top 5 best-selling products?
   select product,count(*) as total_orders
   from store_sales
   group by product
   order by total_orders desc
   limit 5;
#ANS:The top 5 best-selling products are Smartphone(410),Tablet(387),Laptop(374),Smartwatch(369) and Headphones(369)

#Q9.Which season records the highest sales?
   select season,sum(price) as total_sales
   from store_sales
   group by season
   order by total_sales desc;
#ANS:Autumn season records the highest sales.

#Q10.Which age group contributes the highest spending?
    select
        case
            when customer_age < 25 then "Under 25"
            when customer_age between 25 and 40 then "25-40"
            else "Above 40"
		end as age_group,
        sum(price) as total_spending
	from store_sales
    group by age_group;
#ANS:Customers in 25-40 age group contributes the highest spending.

#Q11.What is the average discount applied?
    select avg(discount_applied) as average_discount
    from store_sales;
#ANS:The average discount applied is 21.7340

#Q12.Do repeat customers contribute significantly to sales?
    select
        case
            when previous_sales > 0 then "Repeat Customer"
            else "New Customer"
		end as customer_type,
        count(*) as total_orders
	from store_sales
    group by customer_type;
#ANS:New customers has 20 total orders and Repeat customers has 4980 total orders.

#Q13.Which product generates the highest total revenue?
    select product,sum(price) as total_revenue
    from store_sales
    group by product 
    order by total_revenue desc
    limit 1;
#ANS:Laptop generates the highest total revenue 312306.5187999998.

#Q14.What is the average revenue per transactio?
    select avg(price) as avg_revenue_per_trnsaction
    from store_sales;
#ANS:The average revenue per transaction is 274.7504282599992.

#Q15.Which category has the highest average selling price?
    select category, avg(price) avg_price
    from store_sales
    group by category
    order by avg_price desc;
#ANS:Electronics category has the highest aveerage selling price (577.801894761655).

#Q16.What percentge of total revenue does each category contribute?
	select 
		category,
        sum(price) as category_revenue,
        (sum(price) / (select sum(price)from store_sales)) * 100 as revenue_percentage
    from store_sales
    group by category
    order by revenue_percentage desc;
#ANS: Electronics:80.29278236874642,Home:9.18049976472859,Clothing:5.687346177751162,Sports:4.8393716887741.

#Q17.What is the total discount amount given?
    select sum(actual_price - price) as total_discount_amount
    from store_sales;
#ANS:The total discount amount is 250446.26869999972

#Q18.Which season has the highest average order value?
    select 
         season,
         avg(price) as avg_order_value
	from store_sales
    group by season
	order by avg_order_value desc;

#ANS:Autumn has the highest oreder value (297.8775659694287).

#Q19.What is the average previious sales value across customers?
    select avg(previous_sales) as avg_previous_sales
    from store_sales;
#ANS:The average previous sales is 137.5356.

#Q20.Which customers are the top 5 highest spenders?
    select 
         customer_name,
         sum(price) as total_spent
    from store_sales
    group by customer_name
    order by total_spent desc
    limit 5;
#ANS:Top 5 highest spenders are:
	#Omar Taylor:27201.039399999998
    #Lina Wilson:25830.851599999998
    #Aisha Johnson:18143.061899999997
    #Nora Brown:18138.2171
	#John Wilson:18095.0337
     
#------------END ---- OF -------PROJECT----------#
      
    
   
	
 
 
