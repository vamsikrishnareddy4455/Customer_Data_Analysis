show databases;
use project_customer_segmentation;
show tables;
desc customer;
select * from customer;
select count(invoice_no) as total_no from customer;
select count(*) as total_no from customer;
select * from customer limit 15;
select count(distinct customer_id) 
as total_unique_customers
from customer;
-- checking numerical range
select
min(age) as minimum_age,
max(age) as maximum_age,
avg(age) as average_age,
min(quantity) as minimum_quantity,
max(quantity) as maximum_quantity,
avg(quantity) as average_quantity,
min(price) as minimum_price,
max(price) as maximum_price,
avg(price) as average_price
from customer;
-- Inspecting Transaction Dates
select invoice_date
from customer
order by invoice_date;
select
count(*) as total_records,
count(distinct invoice_no) as unique_invoices,
count(distinct customer_id) as unique_customers
from customer;
select
min(age) as minimum_age,
max(age) as maximum_age,
avg(age) as average_age,
min(quantity) as minimum_quantity,
max(quantity) as maximum_quantity,
min(price) as minimum_price,
max(price) as maximum_price,
avg(price) as average_price,
min(str_to_date(invoice_date, '%d-%m-%Y'))
as first_transaction_date,
max(str_to_date(invoice_date, '%d-%m-%Y'))
as last_transaction_date,
sum(str_to_date(invoice_date, '%d-%m-%Y') is null)
as invalid_dates
from customer;
-- missing values analysis
select
count(*) as total_records,
sum(invoice_no is null) as missing_invoice_no,
sum(customer_id is null) as missing_customer_id,
sum(gender is null) as missing_gender,
sum(age is null) as missing_age,
sum(category is null) as missing_category,
sum(quantity is null) as missing_quantity,
sum(price is null) as missing_price,
sum(payment_method is null) as missing_payment_method,
sum(invoice_date is null) as missing_invoice_date,
sum(shopping_mall is null) as missing_shopping_mall
from customer;
-- checking duplicate records
select
count(*) as total_records,
count(distinct invoice_no) as unique_invoices,
count(*) - count(distinct invoice_no) as duplicate_invoices
from customer;
-- checking duplicate invoices
select invoice_no, 
count(*) as occurrence_count
from customer
group by invoice_no
having count(*) > 0;
-- checking duplicate customers
select customer_id,
count(*) as occurrence_count
from customer
group by customer_id
having count(*) > 0;
-- checking age validation 
select * from customer
where age is null
or age < 18
or age > 100;
-- checking quantity validation
select * from customer
where quantity is null
or quantity <= 0;
-- checking price validation
select * from customer
where price is null
or price <= 0;
-- checking gender validation
select gender,
count(*) as record_count
from customer
group by gender
order by record_count desc;
-- checking product categories
select category,
count(*) as record_count
from customer
group by category
order by record_count desc;
-- checking payment methods
select payment_method,
count(*) as record_count
from customer
group by payment_method
order by record_count desc;
-- checking date validation
select count(*) as total_records,
sum(str_to_date(invoice_date, '%d-%m-%Y') is null
) as invalid_dates,
min(str_to_date(invoice_date, '%d-%m-%Y')
) as first_transaction_date,
max(str_to_date(invoice_date, '%d-%m-%Y')
) as last_transaction_date
from customer;
-- 1.How is the shopping distribution according to gender?
select gender,
count(*) as total_transactions,round(count(*) * 100.0 / (select count(*) from customer),2
) as transaction_percentage
from customer
group by gender
order by total_transactions desc;
-- Identifying which gender purchased a higher quantity of products
select gender,
sum(quantity) as total_products_sold,
round( sum(quantity) * 100.0 /(select sum(quantity) from customer),2
) as product_percentage
from customer
group by gender
order by total_products_sold desc;
select invoice_no,gender,category,quantity,price,
quantity * price as calculated_total
from customer
limit 10;
-- which gender generated more revenue
select gender,
round(sum(quantity * price), 2) as total_revenue,
round( sum(quantity * price) * 100.0 /
(select sum(quantity * price) from customer),
2 ) as revenue_percentage
from customer
group by gender
order by total_revenue desc;
-- Distribution of purchase categories relative to other columns
select category,gender,
count(*) as total_transactions,
sum(quantity) as total_products_sold,
round(sum(quantity * price), 2) as total_revenue
from customer
group by category, gender
order by category, gender;
-- how is the shopping distrubution happening according to age
select case
when age between 18 and 25 then '18-25'
when age between 26 and 35 then '26-35'
when age between 36 and 45 then '36-45'
when age between 46 and 55 then '46-55'
when age between 56 and 65 then '56-65'
when age between 66 and 69 then '66-69'
end as age_group,
count(*) as total_transactions,
round(count(*) * 100.0 /
(select count(*) from customer), 2) 
as transaction_percentage
from customer
group by age_group
order by min(age);
-- Which Age Category Did We Sell More Products To
select case
when age between 18 and 25 then '18-25'
when age between 26 and 35 then '26-35'
when age between 36 and 45 then '36-45'
when age between 46 and 55 then '46-55'
when age between 56 and 65 then '56-65'
when age between 66 and 69 then '66-69'
end as age_group,
sum(quantity) as total_products_sold,
round(sum(quantity) * 100.0 /
(select sum(quantity) from customer),2)
as product_percentage
from customer
group by age_group
order by min(age);
-- Which Age Category Generated More Revenue
select case
when age between 18 and 25 then '18-25'
when age between 26 and 35 then '26-35'
when age between 36 and 45 then '36-45'
when age between 46 and 55 then '46-55'
when age between 56 and 65 then '56-65'
when age between 66 and 69 then '66-69'
end as age_group,
round(sum(quantity * price), 2) as total_revenue,
round(sum(quantity * price) * 100.0 /
(select sum(quantity * price) from customer),2) 
as revenue_percentage
from customer
group by age_group
order by min(age);
-- Distribution of Purchase Categories Relative to Other Columns
select case
when age between 18 and 25 then '18-25'
when age between 26 and 35 then '26-35'
when age between 36 and 45 then '36-45'
when age between 46 and 55 then '46-55'
when age between 56 and 65 then '56-65'
when age between 66 and 69 then '66-69'
end as age_group,category,
count(*) as total_transactions,
sum(quantity) as total_products_sold,
round(sum(quantity * price), 2) as total_revenue
from customer
group by age_group, category
order by min(age), total_revenue desc;
-- Does the payment method have a relation with other columns
select category,payment_method,
count(*) as total_transactions,
sum(quantity) as total_products_sold,
round(sum(quantity * price), 2) as total_revenue
from customer
group by category,payment_method
order by category,
total_revenue desc;
-- which product categories generate the most transactions and revenue at each shopping mall
select shopping_mall,category,
count(*) as total_transactions,
sum(quantity) as total_products_sold,
round(sum(quantity * price), 2) as total_revenue
from customer
group by shopping_mall,category
order by shopping_mall,total_revenue desc;
-- Payment Method vs Gender
select gender,payment_method,
count(*) as total_transactions,
sum(quantity) as total_products_sold,
round(sum(quantity * price), 2) as total_revenue
from customer
group by gender,payment_method
order by gender,
total_transactions desc;
-- Payment Method vs Age Group
select case
when age between 18 and 25 then '18-25'
when age between 26 and 35 then '26-35'
when age between 36 and 45 then '36-45'
when age between 46 and 55 then '46-55'
when age between 56 and 65 then '56-65'
when age between 66 and 69 then '66-69'
end as age_group,payment_method,
count(*) as total_transactions,
sum(quantity) as total_products_sold,
round(sum(quantity * price), 2) as total_revenue
from customer
group by age_group,payment_method
order by min(age),
total_transactions desc;
-- Payment Method vs Shopping Mall
select shopping_mall,payment_method,
count(*) as total_transactions,
sum(quantity) as total_products_sold,
round(sum(quantity * price), 2) as total_revenue
from customer
group by shopping_mall,payment_method
order by shopping_mall,
total_transactions desc;
-- How is the distribution of the payment method
select payment_method,
count(*) as total_transactions,
round(count(*) * 100.0 / (select count(*) from customer),2) 
as transaction_percentage,
sum(quantity) as total_products_sold,
round(sum(quantity * price), 2) as total_revenue,
round(sum(quantity * price) * 100.0 /
(select sum(quantity * price) from customer),2)
as revenue_percentage
from customer
group by payment_method
order by total_transactions desc;
select * from customer;