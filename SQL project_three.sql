
CREATE TABLE categories (
    category_id   INT           PRIMARY KEY,
    name          VARCHAR(100)  NOT NULL,
    department    VARCHAR(100)  NOT NULL
);

CREATE TABLE products_1 (
    product_id    INT             PRIMARY KEY,
    name          VARCHAR(150)    NOT NULL,
    category_id   INT             NOT NULL,
    cost_price    DECIMAL(10, 2)  NOT NULL,
    stock_qty     INT             NOT NULL DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE customers_1 (
    customer_id   INT           PRIMARY KEY,
    name          VARCHAR(150)  NOT NULL,
    email         VARCHAR(150)  UNIQUE NOT NULL,
    city          VARCHAR(100)  NOT NULL,
    signup_date   DATE          NOT NULL
);

CREATE TABLE orders_1 (
    order_id      INT             PRIMARY KEY,
    customer_id   INT             NOT NULL,
    order_date    DATE            NOT NULL,
    status        VARCHAR(50)     NOT NULL,  -- 'completed', 'pending', 'cancelled'
    total_amount  DECIMAL(10, 2)  NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers_1(customer_id)
);

CREATE TABLE order_items_1 (
    item_id       INT             PRIMARY KEY,
    order_id      INT             NOT NULL,
    product_id    INT             NOT NULL,
    quantity      INT             NOT NULL,
    unit_price    DECIMAL(10, 2)  NOT NULL,
    FOREIGN KEY (order_id)    REFERENCES orders_1(order_id),
    FOREIGN KEY (product_id)  REFERENCES products_1(product_id)
);

-- Categories (5 rows)

INSERT INTO categories (category_id, name, department) VALUES
(1, 'Laptops',       'Electronics'),
(2, 'Smartphones',   'Electronics'),
(3, 'Office Chairs', 'Furniture'),
(4, 'Desks',         'Furniture'),
(5, 'Headphones',    'Accessories');

-- Products (12 rows)
INSERT INTO products_1 (product_id, name, category_id, cost_price, stock_qty) VALUES
(1,  'ProBook 14"',          1, 620.00,  30),
(2,  'UltraSlim 15"',        1, 780.00,  12),
(3,  'Budget Laptop X1',     1, 310.00,  45),
(4,  'Galaxy S25',           2, 540.00,  60),
(5,  'Pixel 9',              2, 490.00,   8),
(6,  'Nova Phone Lite',      2, 180.00,  75),
(7,  'ErgoFlex Chair',       3, 210.00,  20),
(8,  'Basic Office Chair',   3,  85.00,   5),
(9,  'StandDesk Pro',        4, 340.00,  18),
(10, 'Corner Desk Classic',  4, 160.00,  22),
(11, 'SoundWave Pro',        5,  95.00,  50),
(12, 'BudgetBuds',           5,  18.00, 110);

-- Customers (10 rows — including 2 who never ordered)
INSERT INTO customers_1 (customer_id, name, email, city, signup_date) VALUES
(1,  'Ada Okafor',       'ada.okafor@email.com',      'Lagos',    '2023-01-15'),
(2,  'Brian Mensah',     'brian.mensah@email.com',    'Accra',    '2023-02-20'),
(3,  'Chidinma Eze',     'chidinma.eze@email.com',    'Abuja',    '2023-03-05'),
(4,  'David Owusu',      'david.owusu@email.com',     'Kumasi',   '2023-04-10'),
(5,  'Emeka Nwosu',      'emeka.nwosu@email.com',     'Lagos',    '2023-05-18'),
(6,  'Fatima Bello',     'fatima.bello@email.com',    'Kano',     '2023-06-01'),
(7,  'Grace Asante',     'grace.asante@email.com',    'Accra',    '2023-07-22'),
(8,  'Henry Dike',       'henry.dike@email.com',      'Enugu',    '2023-08-14'),
(9,  'Ifeoma Chukwu',    'ifeoma.chukwu@email.com',   'Lagos',    '2023-09-30'),  
(10, 'James Boateng',    'james.boateng@email.com',   'Takoradi', '2023-10-05');  

-- Orders (18 rows)
INSERT INTO orders_1 (order_id, customer_id, order_date, status, total_amount) VALUES
(1,  1, '2023-02-01', 'completed',  1299.00),
(2,  1, '2023-05-15', 'completed',   249.00),
(3,  2, '2023-03-10', 'completed',   899.00),
(4,  2, '2023-09-22', 'cancelled',   549.00),
(5,  3, '2023-04-05', 'completed',  1749.00),
(6,  3, '2023-11-18', 'completed',   449.00),
(7,  4, '2023-06-30', 'completed',   599.00),
(8,  4, '2024-01-12', 'pending',     999.00),
(9,  5, '2023-07-08', 'completed',  2199.00),
(10, 5, '2023-08-25', 'completed',   349.00),
(11, 5, '2024-02-14', 'completed',  1099.00),
(12, 6, '2023-10-03', 'completed',   799.00),
(13, 6, '2024-03-19', 'cancelled',   199.00),
(14, 7, '2023-11-07', 'completed',  1499.00),
(15, 7, '2024-01-30', 'completed',   549.00),
(16, 8, '2023-12-20', 'completed',   299.00),
(17, 8, '2024-02-28', 'completed',   749.00),
(18, 8, '2024-04-10', 'completed',  1249.00);

-- Order Items (28 rows)
INSERT INTO order_items_1 (item_id, order_id, product_id, quantity, unit_price) VALUES
-- Order 1: Ada buys a laptop + headphones
(1,  1,  1,  1,  1199.00),
(2,  1,  11, 1,   249.00),  -- Note: total_amount on order = sum of items for completed orders
-- Order 2: Ada buys headphones
(3,  2,  11, 1,   249.00),
-- Order 3: Brian buys a phone
(4,  3,  4,  1,   899.00),
-- Order 4: Brian (cancelled) — phone
(5,  4,  5,  1,   549.00),
-- Order 5: Chidinma buys laptop + chair
(6,  5,  2,  1,  1399.00),
(7,  5,  7,  1,   499.00),  -- adjusted unit price to match order total
-- Order 6: Chidinma buys buds
(8,  6,  12, 3,    49.00),
(9,  6,  11, 1,   299.00),
-- Order 7: David buys a desk
(10, 7,  10, 1,   399.00),
(11, 7,  12, 2,    99.00),  -- premium buds
-- Order 8: David (pending) laptop
(12, 8,  1,  1,   999.00),
-- Order 9: Emeka buys laptop + phone
(13, 9,  2,  1,  1399.00),
(14, 9,  4,  1,   799.00),
-- Order 10: Emeka buys headphones
(15, 10, 11, 1,   349.00),
-- Order 11: Emeka buys desk
(16, 11, 9,  1,  1099.00),
-- Order 12: Fatima buys chair + buds
(17, 12, 7,  1,   599.00),
(18, 12, 11, 1,   199.00),
-- Order 13: Fatima (cancelled)
(19, 13, 12, 4,    49.00),
-- Order 14: Grace buys laptop + phone
(20, 14, 3,  1,   699.00),
(21, 14, 6,  1,   299.00),
(22, 14, 11, 2,   249.00),
-- Order 15: Grace buys chair
(23, 15, 8,  1,   549.00),
-- Order 16: Henry buys buds + phone lite
(24, 16, 12, 2,    79.00),
(25, 16, 6,  1,   149.00),
-- Order 17: Henry buys headphones
(26, 17, 11, 1,   749.00),
-- Order 18: Henry buys laptop
(27, 18, 1,  1,  1249.00);


-- ── 3. QUICK SANITY CHECKS (run these to verify your setup) ──

-- Should return 5 rows
-- SELECT COUNT(*) FROM categories;

-- Should return 10 rows (including 2 with no orders)
-- SELECT COUNT(*) FROM customers;

-- Should show customers 9 and 10 (Ifeoma, James)
-- SELECT name FROM customers
-- LEFT JOIN orders USING (customer_id)
-- WHERE orders.order_id IS NULL;

--Solutions

select*
from customers_1 as c;

select*
from products_1 as p;

select*
from order_items_1  as oo;

select *
from orders_1  as o;

Select*
From categories  as cc;

-- Answer to question 

--Identify the top 10 customers based on total spending by categories.
/**Select
customers_1.customer_id,
customers_1.name,
categories.name
from customers_1
sum (Order_items_1.[Unit_price] * order_items_1.Quantity) as Revenue
join orders_1 as o
on orders_1.Customer_id = Customers_1.Customer_id
join categories as cc
on categories.category_id = products_1.category_id
join orders_1 as ao
on orders_1. = products_1.product_id**/

--Determine the products that generate the highest revenue.

Select
p.name,
p.product_id,
sum(o.quantity * o.[unit_price]) as Revenue_1
from products_1 as p
join order_items_1 as o
On p.product_id = o.product_id
group by 
p.product_id,
p.name
order by revenue_1 desc

select*
from order_items_1 

--Analyze total revenue generated on a monthly basis.

select 
datename(month,order_date),
sum(od.quantity* od.unit_price) as Revenue_2
from orders_1  as o
join order_items_1 as od
On o.order_id = od.order_id 
group by datename(month,order_date)
order by Revenue_2 Desc

--Identify customers who have never placed an order.

select
c.name,
o.order_date
--o.order_id
from customers_1 as c
full outer join orders_1 as o
on c.customer_id = o.customer_id
where o.order_date is null

--Calculate the average (revenue) per customer.

select*
from customers_1





select*
from customers_1 as c;

select*
from products_1 as p;

select*
from order_items_1  as oo;

select *
from orders_1  as o;

Select*
From categories  as cc;


-- Determine the top 5 months with the highest number of orders.

select TOP 5
DATENAME(MONTH, order_date),
oi.quantity
from orders_1  as o
left join order_items_1 as oi
On o.order_id = oi.order_id
order by quantity desc

--Identify products that have never been ordered.

select
p.product_id,
p.name,
oi.order_id
from products_1 as p
left join order_items_1 as oi
On p.product_id = oi.product_id
where oi.order_id is null

--Calculate the total quantity of products sold per category.

select top 5
c.category_id,
c.name,
sum(quantity) as Total_quantity
from categories as c
left join products_1 as p
on p.category_id = c.category_id
left join order_items_1 as oi
on p.product_id = oi.product_id 
group by
c.category_id,
c.name
Order by Total_quantity desc

--Identify customers who have placed more than five orders.

select top 5
c.customer_id,
c.name,
count(quantity) as TotalQty
from customers_1 as c
full outer join orders_1 as o
on o.customer_id = c.customer_id
full outer join order_items_1 as oi
on oi.order_id = o.order_id
group by
c.customer_id,
c.name
having count(quantity) > 5


