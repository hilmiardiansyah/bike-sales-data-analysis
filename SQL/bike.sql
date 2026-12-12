CREATE Table orders (
order_id text primary key,
customer_id text,
order_status text,
order_date text,
required_date text,
shipped_date text,
store_id text,
staff_id text);

CREATE Table customers (
customer_id text,
first_name text,
last_name text,
phone text,
email text,
street text,
city text,
state text,
zip_code text);

CREATE Table staffs(
staff_id text,
first_name text,
last_name text,
email text,
phone text,
active text,
store_id text,
manager_id text);

CREATE Table stores(
store_id text,
store_name text,
phone text,
email text,
street text,
city text,
state text,
zip_code text);

CREATE Table order_items(
order_id text,
item_id text,
product_id text,
quantity text,
list_price float,
discount float);

CREATE Table products(
product_id text,
product_name text,
brand_id text,
category_id text,
model_year text,
list_price float);

CREATE Table stocks(
store_id text,
product_id text,
quantity integer);

CREATE Table categories(
category_id text,
category_name text);

CREATE Table brands(
brand_id text,
brand_name text);

SELECT COUNT(*) AS null_count
FROM order_items
WHERE discount IS NULL;


SELECT * from order_items;

ALTER TABLE order_items
ALTER COLUMN list_price TYPE numeric(100, 2) USING list_price::numeric(100, 2),
ALTER COLUMN discount TYPE numeric(3, 2) USING discount::numeric(3, 2);

---ubah type data-- dari text ke integer
ALTER TABLE order_items
ALTER COLUMN quantity TYPE integer USING quantity::integer;
--------------------------

SELECT 
	a.order_id,
    a.customer_id,
	a.order_date,
	a.store_id,
	b.item_id,
	b.product_id,
	b.list_price
FROM orders a join order_items b on a.order_id = b.order_id;

SELECT 
    c.first_name,
    o.order_id,
    p.product_name,
    oi.quantity * oi.list_price AS total_harga
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

SELECT 
    -- Data Pesanan (Orders & Order Items)
    o.order_id,
    o.order_date,
    o.required_date,
    o.shipped_date,
    o.order_status,
    oi.item_id,
    oi.quantity,
    oi.list_price AS item_price,
    oi.discount,
    (oi.quantity * oi.list_price * (1 - oi.discount)) AS total_item_amount,
    
    -- Data Pelanggan (Customers)
    c.customer_id,
    c.first_name AS customer_first_name,
    c.last_name AS customer_last_name,
    c.city AS customer_city,
    c.state AS customer_state,
    
    -- Data Produk & Kategori (Products, Brands, Categories)
    p.product_id,
    p.product_name,
    p.model_year,
    b.brand_name,
    cat.category_name,
    
    -- Data Toko & Staf (Stores & Staffs)
    s.store_name,
    st.first_name AS staff_first_name,
    st.last_name AS staff_last_name

FROM orders o
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN products p ON oi.product_id = p.product_id
LEFT JOIN brands b ON p.brand_id = b.brand_id
LEFT JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN stores s ON o.store_id = s.store_id
LEFT JOIN staffs st ON o.staff_id = st.staff_id;


SELECT 
    -- Data Pesanan (Orders & Order Items)
    o.order_id,
    o.order_date,
    o.required_date,
    o.shipped_date,
    o.order_status,
    oi.item_id,
    oi.quantity,
    oi.list_price AS item_price,
    oi.discount,
    (oi.quantity * oi.list_price * (1 - oi.discount)) AS total_item_amount,
    
    -- Data Pelanggan (Customers)
    c.customer_id,
	c.first_name || ' ' || c.last_name as customer_name,
    c.city AS customer_city,
    c.state AS customer_state,
    
    -- Data Produk & Kategori (Products, Brands, Categories)
    p.product_id,
    p.product_name,
    p.model_year,
    b.brand_name,
    cat.category_name,
    
    -- Data Toko & Staf (Stores & Staffs)
    s.store_name,
	st.first_name || ' ' || st.last_name as staff_name

FROM orders o
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN products p ON oi.product_id = p.product_id
LEFT JOIN brands b ON p.brand_id = b.brand_id
LEFT JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN stores s ON o.store_id = s.store_id
LEFT JOIN staffs st ON o.staff_id = st.staff_id;

SELECT 
    -- Data Pesanan (Orders & Order Items)
    o.order_id,
    o.order_date,
    o.required_date,
    o.shipped_date,
    o.order_status,
    oi.item_id,
    oi.quantity,
    oi.list_price AS item_price,
    oi.discount,
    
    -- Data Pelanggan (Customers)
    c.customer_id,
	c.first_name || ' ' || c.last_name as customer_name,
    c.city AS customer_city,
    c.state AS customer_state,
    
    -- Data Produk & Kategori (Products, Brands, Categories)
    p.product_id,
    p.product_name,
    p.model_year,
    b.brand_name,
    cat.category_name,
    
    -- Data Toko & Staf (Stores & Staffs)
    s.store_name,
	st.first_name || ' ' || st.last_name as staff_name

FROM orders o
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN products p ON oi.product_id = p.product_id
LEFT JOIN brands b ON p.brand_id = b.brand_id
LEFT JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN stores s ON o.store_id = s.store_id
LEFT JOIN staffs st ON o.staff_id = st.staff_id;