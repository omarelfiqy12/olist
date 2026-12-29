use olist


create table DWH.fact_order_items ( 
order_id VARCHAR(32),
order_item_id int,
product_id VARCHAR(32),
seller_id VARCHAR(32),
shipping_limit_date DATETIME2(7),
price FLOAT,
freight_value FLOAT,
primary key (order_id,order_item_id,product_id,seller_id))

insert into DWH.fact_order_items (order_id,order_item_id,product_id,seller_id,shipping_limit_date,price,freight_value)
select*from dbo.olist_order_items_dataset_clean

select*from DWH.fact_order_items

create table DWH.fact_order_payment(
order_id VARCHAR(32),
payment_sequential int,
payment_type VARCHAR(50),
payment_installments int,
payment_value float,
primary key (order_id,payment_sequential))

insert into DWH.fact_order_payment(order_id,payment_sequential,payment_type,payment_installments,payment_value)
select*from dbo.olist_order_payments_dataset

select*from DWH.fact_order_payment

create table DWH.dimension_customers(
customer_id VARCHAR(32) primary key,
customer_unique_id VARCHAR(32),
customer_zip_code_prefix int,
customer_city VARCHAR(32),
customer_state VARCHAR(2))

insert into DWH.dimension_customers(customer_id,customer_unique_id,customer_zip_code_prefix,customer_city,customer_state)
select*from dbo.olist_customers_dataset

create table DWH.dimension_order_reviews(
review_id VARCHAR(32),
order_id VARCHAR(32),
review_comment_title VARCHAR(max) null,
review_comment_message VARCHAR(max) null,
review_creation_date DATETIME2(7),
review_answer_timestamp DATETIME2(7),
primary key(review_id,order_id))

insert into DWH.dimension_order_reviews(review_id,order_id,review_comment_title,review_comment_message,review_creation_date,review_answer_timestamp)
select review_id,order_id,review_comment_title,review_comment_message,review_creation_date,review_answer_timestamp from dbo.olist_order_reviews_dataset_clean

create table DWH.dimension_orders(
order_id VARCHAR(32) primary key,
customer_id VARCHAR(32),
order_status VARCHAR(32),
order_purchase_timestamp DATETIME2(7),
order_approved_at DATETIME2(7),
order_delivered_carrier_date DATETIME2(7),
order_delivered_customer_date DATETIME2(7),
order_estimated_delivery_date DATETIME2(7))

insert into DWH.dimension_orders (order_id,customer_id,order_status,order_purchase_timestamp,order_approved_at,order_delivered_carrier_date,order_delivered_customer_date,order_estimated_delivery_date)
select*from dbo.olist_orders_dataset_cleans

select*from dwh.dimension_orders

create table DWH.dimension_products(
product_id VARCHAR(32) primary key,
product_category_name VARCHAR(32))

alter table DWH.dimension_products
Alter column product_category_name VARCHAR(100);

insert into DWH.dimension_products(product_id,product_category_name)
select product_id,product_category_name from dbo.olist_products_dataset

select*from DWH.dimension_products

create table DWH.dimension_sellers(
seller_id VARCHAR(32) primary key,
seller_zip_code_prefix int,
seller_city VARCHAR(100),
seller_state varchar(3))

insert into DWH.dimension_sellers(seller_id,seller_zip_code_prefix,seller_city,seller_state)
select*from dbo.olist_sellers_dataset

select*from DWH.dimension_sellers

create table DWH.dimension_product_name(
product_category_name varchar(100) primary key,
product_category_name_english varchar(100))

insert into DWH.dimension_product_name(product_category_name,product_category_name_english)
select*from dbo.product_category_name_translation
select*from DWH.dimension_product_name


