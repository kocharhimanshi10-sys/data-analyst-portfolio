CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10, 2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Aarav Sharma', 'Delhi', '2026-01-05'),
(2, 'Priya Nair', 'Mumbai', '2026-01-12'),
(3, 'Rohan Verma', 'Bengaluru', '2026-02-03'),
(4, 'Sneha Patel', 'Ahmedabad', '2026-02-18'),
(5, 'Kabir Mehta', 'Delhi', '2026-03-02'),
(6, 'Ananya Iyer', 'Chennai', '2026-03-15');

INSERT INTO products VALUES
(101, 'Wireless Mouse', 'Electronics', 799.00),
(102, 'Mechanical Keyboard', 'Electronics', 2999.00),
(103, 'Desk Lamp', 'Home', 1299.00),
(104, 'Laptop Stand', 'Accessories', 1499.00),
(105, 'USB-C Hub', 'Accessories', 1899.00);

INSERT INTO orders VALUES
(1001, 1, 101, '2026-01-10', 2),
(1002, 1, 102, '2026-02-14', 1),
(1003, 2, 103, '2026-01-20', 1),
(1004, 2, 105, '2026-03-05', 2),
(1005, 3, 104, '2026-02-22', 1),
(1006, 4, 101, '2026-03-01', 3),
(1007, 4, 102, '2026-04-11', 1),
(1008, 5, 105, '2026-03-18', 1),
(1009, 6, 103, '2026-04-02', 2),
(1010, 1, 104, '2026-04-15', 1);
