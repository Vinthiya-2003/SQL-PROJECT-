create database ecommerce;
use ecommerce;
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  phone VARCHAR(20),
  address TEXT
);

INSERT INTO customers VALUES
(1, 'Arjun Kumar', 'arjun@mail.com', '9876543210', 'Chennai'),
(2, 'Divya Sharma', 'divya@mail.com', '9001234567', 'Delhi'),
(3, 'Rahul Jain', 'rahul@mail.com', '9887766554', 'Mumbai'),
(4, 'Priya Das', 'priya@mail.com', '8776655443', 'Kolkata'),
(5, 'Sneha Raj', 'sneha@mail.com', '9123456780', 'Bangalore'),
(6, 'Karan Mehta', 'karan@mail.com', '9871234567', 'Ahmedabad'),
(7, 'Meera S', 'meera@mail.com', '9765432109', 'Hyderabad'),
(8, 'Ravi T', 'ravi@mail.com', '9988776655', 'Chennai'),
(9, 'Swathi Nair', 'swathi@mail.com', '9123451212', 'Kochi'),
(10, 'Ajay Dev', 'ajay@mail.com', '9823456789', 'Pune'),
(11, 'Jaya V', 'jaya@mail.com', '9345678901', 'Vizag'),
(12, 'Manoj P', 'manoj@mail.com', '9753124680', 'Trichy'),
(13, 'Aarti S', 'aarti@mail.com', '9123467890', 'Coimbatore'),
(14, 'Deepak Rao', 'deepak@mail.com', '9834567890', 'Indore'),
(15, 'Lavanya K', 'lavanya@mail.com', '9345678123', 'Nagpur'),
(16, 'Imran H', 'imran@mail.com', '9012345678', 'Bhopal'),
(17, 'Keerthi M', 'keerthi@mail.com', '9876541122', 'Madurai'),
(18, 'Farhan Z', 'farhan@mail.com', '9900887766', 'Lucknow'),
(19, 'Pooja C', 'pooja@mail.com', '9988994455', 'Noida'),
(20, 'Gaurav B', 'gaurav@mail.com', '8899776655', 'Raipur');





CREATE TABLE products (
  product_id INT PRIMARY KEY,
  name VARCHAR(100),
  price DECIMAL(10,2),
  stock INT
);

INSERT INTO products VALUES
(101, 'Laptop', 45000.00, 10),
(102, 'Smartphone', 18000.00, 25),
(103, 'Headphones', 1500.00, 50),
(104, 'Smartwatch', 3000.00, 30),
(105, 'Keyboard', 700.00, 40),
(106, 'Mouse', 500.00, 60),
(107, 'Monitor', 8000.00, 15),
(108, 'Printer', 6500.00, 10),
(109, 'Tablet', 12000.00, 12),
(110, 'Webcam', 1600.00, 20),
(111, 'Speaker', 2000.00, 25),
(112, 'Pen Drive', 600.00, 80),
(113, 'External HDD', 5000.00, 10),
(114, 'Router', 2400.00, 18),
(115, 'Charger', 900.00, 35),
(116, 'Power Bank', 1500.00, 22),
(117, 'Graphics Card', 15000.00, 5),
(118, 'RAM 8GB', 3200.00, 17),
(119, 'SSD 256GB', 4000.00, 12),
(120, 'CPU Cooler', 2200.00, 14);






CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders VALUES
(1001, 1, '2025-08-01'),
(1002, 2, '2025-08-01'),
(1003, 3, '2025-08-02'),
(1004, 4, '2025-08-02'),
(1005, 5, '2025-08-03'),
(1006, 6, '2025-08-03'),
(1007, 7, '2025-08-04'),
(1008, 8, '2025-08-04'),
(1009, 9, '2025-08-05'),
(1010, 10, '2025-08-05'),
(1011, 11, '2025-08-06'),
(1012, 12, '2025-08-06'),
(1013, 13, '2025-08-07'),
(1014, 14, '2025-08-07'),
(1015, 15, '2025-08-08'),
(1016, 16, '2025-08-08'),
(1017, 17, '2025-08-09'),
(1018, 18, '2025-08-09'),
(1019, 19, '2025-08-10'),
(1020, 20, '2025-08-10');





CREATE TABLE order_details (
  order_id INT,
  product_id INT,
  quantity INT,
  PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_details VALUES
(1001, 101, 1),
(1002, 103, 2),
(1003, 102, 1),
(1004, 104, 1),
(1005, 105, 1),
(1006, 106, 2),
(1007, 107, 1),
(1008, 108, 1),
(1009, 109, 1),
(1010, 110, 1),
(1011, 111, 1),
(1012, 112, 1),
(1013, 113, 1),
(1014, 114, 1),
(1015, 115, 1),
(1016, 116, 1),
(1017, 117, 1),
(1018, 118, 1),
(1019, 119, 1),
(1020, 120, 1);



CREATE TABLE payments (
  payment_id INT PRIMARY KEY,
  order_id INT,
  amount DECIMAL(10,2),
  payment_date DATE,
  method VARCHAR(50),
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO payments VALUES
(201, 1001, 45000.00, '2025-08-01', 'Credit Card'),
(202, 1002, 3000.00, '2025-08-01', 'UPI'),
(203, 1003, 18000.00, '2025-08-02', 'Net Banking'),
(204, 1004, 3000.00, '2025-08-02', 'Debit Card'),
(205, 1005, 700.00, '2025-08-03', 'Wallet'),
(206, 1006, 1000.00, '2025-08-03', 'Cash on Delivery'),
(207, 1007, 8000.00, '2025-08-04', 'Credit Card'),
(208, 1008, 6500.00, '2025-08-04', 'UPI'),
(209, 1009, 12000.00, '2025-08-05', 'Debit Card'),
(210, 1010, 1600.00, '2025-08-05', 'Wallet'),
(211, 1011, 2000.00, '2025-08-06', 'UPI'),
(212, 1012, 600.00, '2025-08-06', 'Net Banking'),
(213, 1013, 5000.00, '2025-08-07', 'Debit Card'),
(214, 1014, 2400.00, '2025-08-07', 'Cash'),
(215, 1015, 900.00, '2025-08-08', 'Wallet'),
(216, 1016, 1500.00, '2025-08-08', 'UPI'),
(217, 1017, 15000.00, '2025-08-09', 'Credit Card'),
(218, 1018, 3200.00, '2025-08-09', 'UPI'),
(219, 1019, 4000.00, '2025-08-10', 'Debit Card'),
(220, 1020, 2200.00, '2025-08-10', 'Net Banking');




CREATE TABLE shipments (
  shipment_id INT PRIMARY KEY,
  order_id INT,
  shipped_date DATE,
  status VARCHAR(50),
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO shipments VALUES
(301, 1001, '2025-08-02', 'Delivered'),
(302, 1002, '2025-08-02', 'Delivered'),
(303, 1003, '2025-08-03', 'In Transit'),
(304, 1004, '2025-08-03', 'Pending'),
(305, 1005, '2025-08-04', 'Shipped'),
(306, 1006, '2025-08-04', 'Delivered'),
(307, 1007, '2025-08-05', 'Delivered'),
(308, 1008, '2025-08-05', 'Delivered'),
(309, 1009, '2025-08-06', 'In Transit'),
(310, 1010, '2025-08-06', 'Shipped'),
(311, 1011, '2025-08-07', 'Delivered'),
(312, 1012, '2025-08-07', 'Shipped'),
(313, 1013, '2025-08-08', 'Delivered'),
(314, 1014, '2025-08-08', 'Pending'),
(315, 1015, '2025-08-09', 'Delivered'),
(316, 1016, '2025-08-09', 'Delivered'),
(317, 1017, '2025-08-10', 'In Transit'),
(318, 1018, '2025-08-10', 'Delivered'),
(319, 1019, '2025-08-11', 'Shipped'),
(320, 1020, '2025-08-11', 'Pending');