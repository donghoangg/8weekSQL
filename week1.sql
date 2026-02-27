create database eight_weekchallenge;
go
use eight_weekchallenge;
go

CREATE SCHEMA dannys_diner;
GO

CREATE TABLE dannys_diner.sales (
  "customer_id" VARCHAR(1),
  "order_date" DATE,
  "product_id" INTEGER
);

INSERT INTO dannys_diner.sales
  ("customer_id", "order_date", "product_id")
VALUES
  ('A', '2021-01-01', '1'),
  ('A', '2021-01-01', '2'),
  ('A', '2021-01-07', '2'),
  ('A', '2021-01-10', '3'),
  ('A', '2021-01-11', '3'),
  ('A', '2021-01-11', '3'),
  ('B', '2021-01-01', '2'),
  ('B', '2021-01-02', '2'),
  ('B', '2021-01-04', '1'),
  ('B', '2021-01-11', '1'),
  ('B', '2021-01-16', '3'),
  ('B', '2021-02-01', '3'),
  ('C', '2021-01-01', '3'),
  ('C', '2021-01-01', '3'),
  ('C', '2021-01-07', '3');
 

CREATE TABLE dannys_diner.menu (
  "product_id" INTEGER,
  "product_name" VARCHAR(5),
  "price" INTEGER
);

INSERT INTO dannys_diner.menu
  ("product_id", "product_name", "price")
VALUES
  ('1', 'sushi', '10'),
  ('2', 'curry', '15'),
  ('3', 'ramen', '12');
  

CREATE TABLE dannys_diner.members (
  "customer_id" VARCHAR(1),
  "join_date" DATE
);

INSERT INTO dannys_diner.members
  ("customer_id", "join_date")
VALUES
  ('A', '2021-01-07'),
  ('B', '2021-01-09');

USE eight_weekchallenge;
go


-- 1, What is the total amount each customer spent at the restaurant?
select 
s.customer_id,
sum(m.price) as total_revenue
from dannys_diner.sales s
join dannys_diner.menu m
on s.product_id = m.product_id
group by s.customer_id;

-- 2,How many days has each customer visited the restaurant?
select 
datediff(day, min(order_date), getdate()) as days_since_first_visit,
customer_id
from dannys_diner.sales
group by customer_id;

-- 3,What was the first item from the menu purchased by each customer
SELECT
s.customer_id,
m.product_name
from dannys_diner.sales s 
join dannys_diner.menu m on s.product_id = m.product_id
where s.order_date = (select MIN(order_date) from dannys_diner.sales where customer_id = s.customer_id);