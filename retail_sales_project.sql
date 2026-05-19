-- ============================================================
--   RETAIL SALES ANALYTICS PROJECT
--   Oracle Application - 2026 Batch
--   By: [Your Name]
-- ============================================================


-- ============================================================
-- STEP 1: CREATE TABLES
-- ============================================================

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50),
    segment VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Stores (
    store_id INT PRIMARY KEY,
    city VARCHAR(50),
    region VARCHAR(50),
    manager_name VARCHAR(100)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    store_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    discount DECIMAL(4,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


-- ============================================================
-- STEP 2: INSERT DUMMY DATA
-- ============================================================

-- Customers
INSERT INTO Customers VALUES (1, 'Ravi Kumar', 'Hyderabad', 'Retail');
INSERT INTO Customers VALUES (2, 'Priya Sharma', 'Mumbai', 'Wholesale');
INSERT INTO Customers VALUES (3, 'Arjun Reddy', 'Bangalore', 'Retail');
INSERT INTO Customers VALUES (4, 'Sneha Patel', 'Chennai', 'Retail');
INSERT INTO Customers VALUES (5, 'Kiran Rao', 'Hyderabad', 'Wholesale');
INSERT INTO Customers VALUES (6, 'Meena Iyer', 'Delhi', 'Retail');
INSERT INTO Customers VALUES (7, 'Suresh Babu', 'Pune', 'Retail');
INSERT INTO Customers VALUES (8, 'Divya Nair', 'Kochi', 'Wholesale');
INSERT INTO Customers VALUES (9, 'Rahul Gupta', 'Jaipur', 'Retail');
INSERT INTO Customers VALUES (10, 'Ananya Singh', 'Kolkata', 'Retail');

-- Products
INSERT INTO Products VALUES (1, 'Laptop', 'Electronics', 55000.00);
INSERT INTO Products VALUES (2, 'Mobile Phone', 'Electronics', 18000.00);
INSERT INTO Products VALUES (3, 'T-Shirt', 'Clothing', 499.00);
INSERT INTO Products VALUES (4, 'Jeans', 'Clothing', 1299.00);
INSERT INTO Products VALUES (5, 'Rice Bag 10kg', 'Grocery', 850.00);
INSERT INTO Products VALUES (6, 'Cooking Oil 5L', 'Grocery', 750.00);
INSERT INTO Products VALUES (7, 'Headphones', 'Electronics', 3500.00);
INSERT INTO Products VALUES (8, 'Notebook Set', 'Stationery', 199.00);
INSERT INTO Products VALUES (9, 'Desk Chair', 'Furniture', 8500.00);
INSERT INTO Products VALUES (10, 'Water Bottle', 'Accessories', 350.00);

-- Stores
INSERT INTO Stores VALUES (1, 'Hyderabad', 'South', 'Venkat Rao');
INSERT INTO Stores VALUES (2, 'Mumbai', 'West', 'Ramesh Shah');
INSERT INTO Stores VALUES (3, 'Delhi', 'North', 'Amit Verma');
INSERT INTO Stores VALUES (4, 'Bangalore', 'South', 'Kiran Hegde');

-- Orders
INSERT INTO Orders VALUES (101, 1, 1, '2024-01-15', 'Completed');
INSERT INTO Orders VALUES (102, 2, 2, '2024-01-20', 'Completed');
INSERT INTO Orders VALUES (103, 3, 4, '2024-02-05', 'Completed');
INSERT INTO Orders VALUES (104, 4, 1, '2024-02-18', 'Cancelled');
INSERT INTO Orders VALUES (105, 5, 1, '2024-03-01', 'Completed');
INSERT INTO Orders VALUES (106, 6, 3, '2024-03-15', 'Completed');
INSERT INTO Orders VALUES (107, 7, 2, '2024-04-10', 'Completed');
INSERT INTO Orders VALUES (108, 8, 4, '2024-04-22', 'Returned');
INSERT INTO Orders VALUES (109, 9, 3, '2024-05-05', 'Completed');
INSERT INTO Orders VALUES (110, 10, 1, '2024-05-20', 'Completed');
INSERT INTO Orders VALUES (111, 1, 1, '2024-06-01', 'Completed');
INSERT INTO Orders VALUES (112, 2, 2, '2024-06-15', 'Completed');
INSERT INTO Orders VALUES (113, 3, 4, '2024-07-10', 'Completed');
INSERT INTO Orders VALUES (114, 5, 1, '2024-07-25', 'Completed');
INSERT INTO Orders VALUES (115, 6, 3, '2024-08-05', 'Cancelled');

-- Order_Items
INSERT INTO Order_Items VALUES (1,  101, 1, 1, 0.05);
INSERT INTO Order_Items VALUES (2,  101, 7, 2, 0.00);
INSERT INTO Order_Items VALUES (3,  102, 3, 5, 0.10);
INSERT INTO Order_Items VALUES (4,  102, 4, 2, 0.10);
INSERT INTO Order_Items VALUES (5,  103, 2, 1, 0.05);
INSERT INTO Order_Items VALUES (6,  104, 5, 3, 0.00);
INSERT INTO Order_Items VALUES (7,  105, 6, 4, 0.05);
INSERT INTO Order_Items VALUES (8,  106, 9, 1, 0.00);
INSERT INTO Order_Items VALUES (9,  107, 10, 6, 0.00);
INSERT INTO Order_Items VALUES (10, 108, 1, 1, 0.08);
INSERT INTO Order_Items VALUES (11, 109, 8, 10, 0.00);
INSERT INTO Order_Items VALUES (12, 110, 2, 2, 0.05);
INSERT INTO Order_Items VALUES (13, 111, 3, 3, 0.00);
INSERT INTO Order_Items VALUES (14, 112, 6, 2, 0.05);
INSERT INTO Order_Items VALUES (15, 113, 9, 1, 0.10);
INSERT INTO Order_Items VALUES (16, 114, 5, 5, 0.00);
INSERT INTO Order_Items VALUES (17, 115, 4, 1, 0.00);


-- ============================================================
-- STEP 3: ANALYSIS QUERIES
-- ============================================================

-- -----------------------------------------------------------
-- QUERY 1: Customer wise Total Spending (JOIN)
-- -----------------------------------------------------------
SELECT 
    c.name AS Customer_Name,
    c.city,
    c.segment,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(oi.quantity * p.price * (1 - oi.discount)) AS Total_Spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY c.name, c.city, c.segment
ORDER BY Total_Spent DESC;


-- -----------------------------------------------------------
-- QUERY 2: Top Selling Products (SUBQUERY)
-- -----------------------------------------------------------
SELECT name, category, price
FROM Products
WHERE product_id IN (
    SELECT product_id
    FROM Order_Items
    GROUP BY product_id
    HAVING SUM(quantity) >= 3
)
ORDER BY price DESC;


-- -----------------------------------------------------------
-- QUERY 3: Monthly Revenue Trend
-- -----------------------------------------------------------
SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS Month,
    SUM(oi.quantity * p.price * (1 - oi.discount)) AS Monthly_Revenue,
    COUNT(DISTINCT o.order_id) AS Orders_Count
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY Month;


-- -----------------------------------------------------------
-- QUERY 4: Region wise Sales Performance (JOIN + GROUP BY)
-- -----------------------------------------------------------
SELECT 
    s.region,
    s.city AS Store_City,
    s.manager_name,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(oi.quantity * p.price * (1 - oi.discount)) AS Total_Revenue
FROM Stores s
JOIN Orders o ON s.store_id = o.store_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY s.region, s.city, s.manager_name
ORDER BY Total_Revenue DESC;


-- -----------------------------------------------------------
-- QUERY 5: Category wise Revenue Breakdown
-- -----------------------------------------------------------
SELECT 
    p.category,
    SUM(oi.quantity) AS Units_Sold,
    SUM(oi.quantity * p.price * (1 - oi.discount)) AS Category_Revenue
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
JOIN Orders o ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY p.category
ORDER BY Category_Revenue DESC;


-- -----------------------------------------------------------
-- QUERY 6: Cancelled and Returned Orders Analysis
-- -----------------------------------------------------------
SELECT 
    o.status,
    COUNT(o.order_id) AS Order_Count,
    SUM(oi.quantity * p.price) AS Lost_Revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status IN ('Cancelled', 'Returned')
GROUP BY o.status;


-- -----------------------------------------------------------
-- QUERY 7: Top 5 Customers by Spending (SUBQUERY)
-- -----------------------------------------------------------
SELECT name, city, total_spent
FROM (
    SELECT 
        c.name,
        c.city,
        SUM(oi.quantity * p.price * (1 - oi.discount)) AS total_spent
    FROM Customers c
    JOIN Orders o ON c.customer_id = o.customer_id
    JOIN Order_Items oi ON o.order_id = oi.order_id
    JOIN Products p ON oi.product_id = p.product_id
    WHERE o.status = 'Completed'
    GROUP BY c.name, c.city
) AS customer_summary
ORDER BY total_spent DESC
LIMIT 5;


-- -----------------------------------------------------------
-- QUERY 8: Customer Segment Revenue Comparison
-- -----------------------------------------------------------
SELECT 
    c.segment,
    COUNT(DISTINCT c.customer_id) AS Customer_Count,
    SUM(oi.quantity * p.price * (1 - oi.discount)) AS Segment_Revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY c.segment;


-- ============================================================
-- END OF PROJECT
-- ============================================================
