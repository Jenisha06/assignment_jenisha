CREATE TABLE Users (
    uid INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INTEGER,
    gender VARCHAR(10),
    address VARCHAR(255),
    created_at VARCHAR(50) DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price REAL NOT NULL,
    created_at VARCHAR(50) DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Cart (
    cid INTEGER PRIMARY KEY,
    uid INTEGER,
    created_at VARCHAR(50) DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (uid) REFERENCES Users(uid)
);

CREATE TABLE CartItems (
    cart_item_id INTEGER PRIMARY KEY,
    cid INTEGER,
    product_id INTEGER,
    quantity INTEGER NOT NULL,
    FOREIGN KEY (cid) REFERENCES Cart(cid),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Orders (
    oid INTEGER PRIMARY KEY,
    uid INTEGER,
    order_date VARCHAR(50) DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20),
    FOREIGN KEY (uid) REFERENCES Users(uid)
);

CREATE TABLE OrderItems (
    order_item_id INTEGER PRIMARY KEY,
    oid INTEGER,
    product_id INTEGER,
    quantity INTEGER NOT NULL,
    price_at_time REAL NOT NULL,
    FOREIGN KEY (oid) REFERENCES Orders(oid),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
    payment_id INTEGER PRIMARY KEY,
    oid INTEGER,
    amount REAL NOT NULL,
    status VARCHAR(20),
    payment_date VARCHAR(50) DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (oid) REFERENCES Orders(oid)
);


INSERT INTO Users (uid, name, email, age, gender, address) VALUES
(1, 'Aisha', 'aisha@gmail.com', 20, 'Female', 'Mangalore'),
(2, 'Rahul', 'rahul@gmail.com', 22, 'Male', 'Bangalore'),
(3, 'Zara', 'zara@gmail.com', 19, 'Female', 'Udupi'),
(4, 'Arjun', 'arjun@gmail.com', 23, 'Male', 'Delhi'),
(5, 'Fatima', 'fatima@gmail.com', 21, 'Female', 'Hyderabad'),
(6, 'Kiran', 'kiran@gmail.com', 24, 'Male', 'Chennai'),
(7, 'Neha', 'neha@gmail.com', 20, 'Female', 'Mumbai'),
(8, 'Imran', 'imran@gmail.com', 25, 'Male', 'Pune'),
(9, 'Sneha', 'sneha@gmail.com', 22, 'Female', 'Kolkata'),
(10, 'Vikram', 'vikram@gmail.com', 26, 'Male', 'Jaipur');


INSERT INTO Products (product_id, product_name, price) VALUES
(1, 'Laptop', 60000),
(2, 'Mouse', 500),
(3, 'Keyboard', 1500),
(4, 'Headphones', 2000),
(5, 'Smartphone', 30000),
(6, 'Charger', 800),
(7, 'Tablet', 25000),
(8, 'Camera', 45000),
(9, 'Speaker', 3500),
(10, 'Monitor', 12000);

INSERT INTO Cart (cid, uid) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

INSERT INTO CartItems (cart_item_id, cid, product_id, quantity) VALUES
(1,1,1,1),
(2,1,2,2),
(3,2,3,1),
(4,2,4,1),
(5,3,5,1),
(6,4,6,3),
(7,5,7,1),
(8,6,8,1),
(9,7,9,2),
(10,8,10,1),
(11,9,2,1),
(12,10,3,2);

INSERT INTO Orders (oid, uid, status) VALUES
(1,1,'completed'),
(2,2,'completed'),
(3,3,'pending'),
(4,4,'completed'),
(5,5,'pending'),
(6,6,'completed'),
(7,7,'completed'),
(8,8,'pending'),
(9,9,'completed'),
(10,10,'completed');

INSERT INTO OrderItems (order_item_id, oid, product_id, quantity, price_at_time) VALUES
(1,1,1,1,60000),
(2,1,2,2,500),
(3,2,3,1,1500),
(4,3,5,1,30000),
(5,4,4,1,2000),
(6,5,6,2,800),
(7,6,7,1,25000),
(8,7,8,1,45000),
(9,8,9,2,3500),
(10,9,10,1,12000),
(11,10,2,1,500),
(12,10,3,1,1500);


INSERT INTO Payments (payment_id, oid, amount, status) VALUES
(1,1,61000,'success'),
(2,2,1500,'success'),
(3,3,30000,'failed'),
(4,4,2000,'success'),
(5,5,1600,'failed'),
(6,6,25000,'success'),
(7,7,45000,'success'),
(8,8,7000,'failed'),
(9,9,12000,'success'),
(10,10,2000,'success');

SELECT * FROM Products;
SELECT COUNT(*) AS total_users FROM Users;
SELECT COUNT(*) AS total_orders FROM Orders;
SELECT * FROM Payments WHERE status = 'success';
SELECT * FROM Products WHERE price > 10000;
SELECT SUM(amount) AS total_revenue FROM Payments WHERE status = 'success';

SELECT Orders.oid, Users.name, Orders.order_date, Orders.status
FROM Orders
JOIN Users ON Orders.uid = Users.uid;

SELECT Orders.oid, Products.product_name, OrderItems.quantity, OrderItems.price_at_time
FROM OrderItems
JOIN Orders ON OrderItems.oid = Orders.oid
JOIN Products ON OrderItems.product_id = Products.product_id;