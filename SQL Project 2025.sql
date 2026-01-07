create database bikes;
use bikes;
-- Create Bike_Master
CREATE TABLE Bike_Master (
    Model_Code VARCHAR(20) PRIMARY KEY,
    Bike_Model VARCHAR(100),
    Category VARCHAR(50),
    Fuel_Type VARCHAR(20),
    On_Road_Price DECIMAL(10,2)
);

-- Create Dealer_Master
CREATE TABLE Dealer_Master (
    Dealer_Code VARCHAR(20) PRIMARY KEY,
    Dealer_Name VARCHAR(100),
    District VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

-- Create Customer_Master
CREATE TABLE Customer_Master (
    Customer_ID VARCHAR(20) PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    City VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

-- Create Orders table
CREATE TABLE Orders (
    Order_ID VARCHAR(20) PRIMARY KEY,
    Customer_ID VARCHAR(20),
    Dealer_Code VARCHAR(20),
    Model_Code VARCHAR(20),
    Order_Date DATE,
    Expected_Delivery_Date DATE,
    Actual_Delivery_Date DATE,
    Stages TEXT,
    Stage_Updated_Timestamp DATETIME,
    FOREIGN KEY (Customer_ID) REFERENCES Customer_Master(Customer_ID),
    FOREIGN KEY (Dealer_Code) REFERENCES Dealer_Master(Dealer_Code),
    FOREIGN KEY (Model_Code) REFERENCES Bike_Master(Model_Code)
);
INSERT INTO Bike_Master VALUES
('MOD101', 'TVS Apache RTR 160', 'Street', 'Petrol', 118000.00),
('MOD102', 'TVS Apache RTR 200', 'Street', 'Petrol', 145000.00),
('MOD103', 'Royal Enfield Classic 350', 'Cruiser', 'Petrol', 195000.00),
('MOD104', 'Royal Enfield Himalayan', 'Adventure', 'Petrol', 215000.00),
('MOD105', 'Bajaj Pulsar NS200', 'Street', 'Petrol', 155000.00),
('MOD106', 'Yamaha R15 V4', 'Sports', 'Petrol', 182000.00),
('MOD107', 'Honda Activa 6G', 'Scooter', 'Petrol', 78000.00),
('MOD108', 'Ola S1 Pro', 'Electric', 'Electric', 140000.00);
INSERT INTO Dealer_Master VALUES
('DLR001', 'Chennai Wheels', 'Chennai', 'chennaiwheels@gmail.com', '9876543210'),
('DLR002', 'Bangalore Motors', 'Bangalore', 'blrmotors@gmail.com', '9876501234'),
('DLR003', 'Hyderabad Bikes', 'Hyderabad', 'hydbikes@gmail.com', '9988776655'),
('DLR004', 'Coimbatore Riders', 'Coimbatore', 'cberiders@gmail.com', '9090909090'),
('DLR005', 'Madurai Motors', 'Madurai', 'mdrmotors@gmail.com', '9797979797');
INSERT INTO Customer_Master VALUES
('CUS001', 'Arun Kumar', 'Male', 28, 'Chennai', 'arunk@gmail.com', '9999988888'),
('CUS002', 'Priya Sharma', 'Female', 32, 'Bangalore', 'priya@gmail.com', '9888877777'),
('CUS003', 'Rahul Verma', 'Male', 25, 'Hyderabad', 'rahulv@gmail.com', '9777766666'),
('CUS004', 'Sneha Iyer', 'Female', 29, 'Chennai', 'sneha@gmail.com', '9666655555'),
('CUS005', 'Vijay Kumar', 'Male', 35, 'Coimbatore', 'vijay@gmail.com', '9555544444'),
('CUS006', 'Anjali Mehta', 'Female', 27, 'Bangalore', 'anjali@gmail.com', '9444433333'),
('CUS007', 'Suresh R', 'Male', 41, 'Madurai', 'suresh@gmail.com', '9333322222'),
('CUS008', 'Karthik S', 'Male', 23, 'Chennai', 'karthik@gmail.com', '9222211111'),
('CUS009', 'Meena Patel', 'Female', 31, 'Hyderabad', 'meena@gmail.com', '9111100000'),
('CUS010', 'Naveen Das', 'Male', 34, 'Bangalore', 'naveen@gmail.com', '9000099999');
INSERT INTO Orders VALUES
('ORD1001','CUS001','DLR001','MOD101','2024-01-15','2024-02-28','2024-02-25',
'Quotation;Confirmed;Engine_Setup;Final_Assembly;Quality_Check;Delivered',
'2024-02-25 10:35:00'),
('ORD1002','CUS002','DLR002','MOD106','2024-01-20','2024-03-01','2024-02-27',
'Quotation;Confirmed;Assembly;QC;Delivered',
'2024-02-27 15:10:00'),
('ORD1003','CUS003','DLR003','MOD105','2024-02-05','2024-03-20',NULL,
'Quotation;Confirmed;Engine_Setup',
'2024-02-15 11:00:00'),
('ORD1004','CUS004','DLR001','MOD103','2024-02-10','2024-03-25','2024-03-22',
'Quotation;Confirmed;Assembly;QC;Delivered',
'2024-03-22 16:40:00'),
('ORD1005','CUS005','DLR004','MOD104','2024-02-18','2024-04-05',NULL,
'Quotation;Confirmed',
'2024-02-20 09:30:00'),
('ORD1006','CUS006','DLR002','MOD107','2024-03-01','2024-03-20','2024-03-18',
'Quotation;Confirmed;Delivered',
'2024-03-18 13:15:00'),
('ORD1007','CUS007','DLR005','MOD102','2024-03-05','2024-04-15',NULL,
'Quotation;Confirmed;Assembly',
'2024-03-20 12:00:00'),
('ORD1008','CUS008','DLR001','MOD108','2024-03-10','2024-04-30',NULL,
'Quotation;Confirmed;Battery_Install',
'2024-03-25 14:45:00'),
('ORD1009','CUS009','DLR003','MOD101','2024-03-15','2024-04-10','2024-04-08',
'Quotation;Confirmed;Assembly;Delivered',
'2024-04-08 17:20:00'),
('ORD1010','CUS010','DLR002','MOD103','2024-03-18','2024-05-01',NULL,
'Quotation',
'2024-03-18 10:00:00'),
('ORD1011','CUS002','DLR002','MOD107','2024-04-01','2024-04-15','2024-04-14',
'Quotation;Confirmed;Delivered',
'2024-04-14 11:50:00'),
('ORD1012','CUS001','DLR001','MOD105','2024-04-05','2024-05-20',NULL,
'Quotation;Confirmed',
'2024-04-06 09:10:00');

Q1: Count total number of orders
DELIMITER //
CREATE PROCEDURE sp_total_orders()
BEGIN
    SELECT COUNT(*) AS total_orders FROM Orders;
END //
DELIMITER ;
Q2: List all unique dealers
DELIMITER //
CREATE PROCEDURE sp_unique_dealers()
BEGIN
    SELECT DISTINCT Dealer_Name FROM Dealer_Master;
END //
DELIMITER ;
Q3: Get total orders per dealer
DELIMITER //
CREATE PROCEDURE sp_orders_per_dealer()
BEGIN
    SELECT Dealer_Code, COUNT(*) AS total_orders
    FROM Orders
    GROUP BY Dealer_Code;
END //
DELIMITER ;
Q4: Find distinct bike models ordered
DELIMITER //
CREATE PROCEDURE sp_distinct_models_ordered()
BEGIN
    SELECT DISTINCT b.Bike_Model
    FROM Orders o
    JOIN Bike_Master b ON o.Model_Code = b.Model_Code;
END //
DELIMITER ;
Q5: Customer names who ordered from Chennai
DELIMITER //
CREATE PROCEDURE sp_customers_ordered_chennai()
BEGIN
    SELECT DISTINCT c.Customer_Name
    FROM Orders o
    JOIN Customer_Master c ON o.Customer_ID = c.Customer_ID
    JOIN Dealer_Master d ON o.Dealer_Code = d.Dealer_Code
    WHERE d.District = 'Chennai';
END //
DELIMITER ;
Q6: Count incomplete orders
DELIMITER //
CREATE PROCEDURE sp_incomplete_orders()
BEGIN
    SELECT COUNT(*) AS incomplete_orders
    FROM Orders
    WHERE Actual_Delivery_Date IS NULL;
END //
DELIMITER ;
Q7: Orders placed in a given year
DELIMITER //
CREATE PROCEDURE sp_orders_by_year(IN p_year INT)
BEGIN
    SELECT *
    FROM Orders
    WHERE YEAR(Order_Date) = p_year;
END //
DELIMITER ;
Q8: Orders with Expected Delivery in Jan 2024
DELIMITER //
CREATE PROCEDURE sp_expected_delivery_jan_2024()
BEGIN
    SELECT *
    FROM Orders
    WHERE Expected_Delivery_Date BETWEEN '2024-01-01' AND '2024-01-31';
END //
DELIMITER ;
Q9: Dealer-wise orders sorted desc
DELIMITER //
CREATE PROCEDURE sp_dealer_orders_desc()
BEGIN
    SELECT Dealer_Code, COUNT(*) AS order_count
    FROM Orders
    GROUP BY Dealer_Code
    ORDER BY order_count DESC;
END //
DELIMITER ;
Q10: Customers with more than 1 order
DELIMITER //
CREATE PROCEDURE sp_repeat_customers()
BEGIN
    SELECT Customer_ID, COUNT(*) AS order_count
    FROM Orders
    GROUP BY Customer_ID
    HAVING COUNT(*) > 1;
END //
DELIMITER ;
Q11: Orders not yet delivered
DELIMITER //
CREATE PROCEDURE sp_pending_orders()
BEGIN
    SELECT *
    FROM Orders
    WHERE Actual_Delivery_Date IS NULL;
END //
DELIMITER ;
Q12: Top 5 models by order count
DELIMITER //
CREATE PROCEDURE sp_top_5_models()
BEGIN
    SELECT b.Bike_Model, COUNT(*) AS total_orders
    FROM Orders o
    JOIN Bike_Master b ON o.Model_Code = b.Model_Code
    GROUP BY b.Bike_Model
    ORDER BY total_orders DESC
    LIMIT 5;
END //
DELIMITER ;
Q13: Customers from Madurai
DELIMITER //
CREATE PROCEDURE sp_customers_madurai()
BEGIN
    SELECT *
    FROM Customer_Master
    WHERE City = 'Madurai';
END //
DELIMITER ;
Q14: Orders per month in 2024
DELIMITER //
CREATE PROCEDURE sp_orders_per_month_2024()
BEGIN
    SELECT MONTH(Order_Date) AS month, COUNT(*) AS total_orders
    FROM Orders
    WHERE YEAR(Order_Date) = 2024
    GROUP BY MONTH(Order_Date);
END //
DELIMITER ;
Q15: Most recent order
DELIMITER //
CREATE PROCEDURE sp_most_recent_order()
BEGIN
    SELECT *
    FROM Orders
    ORDER BY Order_Date DESC
    LIMIT 1;
END //
DELIMITER ;
Q16: Delivery duration for each order
DELIMITER //
CREATE PROCEDURE sp_delivery_duration()
BEGIN
    SELECT Order_ID,
           DATEDIFF(Actual_Delivery_Date, Order_Date) AS delivery_days
    FROM Orders
    WHERE Actual_Delivery_Date IS NOT NULL;
END //
DELIMITER ;
Q17: Delayed orders
DELIMITER //
CREATE PROCEDURE sp_delayed_orders()
BEGIN
    SELECT *
    FROM Orders
    WHERE Actual_Delivery_Date > Expected_Delivery_Date;
END //
DELIMITER ;
Q18: Order ID with Dealer Name
DELIMITER //
CREATE PROCEDURE sp_orders_with_dealer()
BEGIN
    SELECT o.Order_ID, d.Dealer_Name
    FROM Orders o
    JOIN Dealer_Master d ON o.Dealer_Code = d.Dealer_Code;
END //
DELIMITER ;
Q19: Customers who bought same model more than once
DELIMITER //
CREATE PROCEDURE sp_same_model_repeat()
BEGIN
    SELECT Customer_ID, Model_Code, COUNT(*) AS count_orders
    FROM Orders
    GROUP BY Customer_ID, Model_Code
    HAVING COUNT(*) > 1;
END //
DELIMITER ;
Q20: Orders per bike category
DELIMITER //
CREATE PROCEDURE sp_orders_by_category()
BEGIN
    SELECT b.Category, COUNT(*) AS total_orders
    FROM Orders o
    JOIN Bike_Master b ON o.Model_Code = b.Model_Code
    GROUP BY b.Category;
END //
DELIMITER ;
Q21: Model-wise average delivery duration
DELIMITER //
CREATE PROCEDURE sp_avg_delivery_by_model()
BEGIN
    SELECT b.Bike_Model,
           AVG(DATEDIFF(o.Actual_Delivery_Date, o.Order_Date)) AS avg_days
    FROM Orders o
    JOIN Bike_Master b ON o.Model_Code = b.Model_Code
    WHERE o.Actual_Delivery_Date IS NOT NULL
    GROUP BY b.Bike_Model;
END //
DELIMITER ;
Q22: Delivery status using CASE
DELIMITER //
CREATE PROCEDURE sp_delivery_status()
BEGIN
    SELECT Order_ID,
           CASE
               WHEN Actual_Delivery_Date IS NULL THEN 'Pending'
               WHEN Actual_Delivery_Date <= Expected_Delivery_Date THEN 'On Time'
               ELSE 'Delayed'
           END AS Delivery_Status
    FROM Orders;
END //
DELIMITER ;
Q23: Revenue per model
DELIMITER //
CREATE PROCEDURE sp_revenue_per_model()
BEGIN
    SELECT b.Bike_Model,
           SUM(b.On_Road_Price) AS total_revenue
    FROM Orders o
    JOIN Bike_Master b ON o.Model_Code = b.Model_Code
    GROUP BY b.Bike_Model;
END //
DELIMITER ;
Q29: Rank models by order count
DELIMITER //
CREATE PROCEDURE sp_rank_models()
BEGIN
    SELECT Bike_Model,
           COUNT(*) AS total_orders,
           RANK() OVER (ORDER BY COUNT(*) DESC) AS model_rank
    FROM Orders o
    JOIN Bike_Master b ON o.Model_Code = b.Model_Code
    GROUP BY Bike_Model;
END //
DELIMITER ;
Q34: Running total of orders
DELIMITER //
CREATE PROCEDURE sp_running_total_orders()
BEGIN
    SELECT Order_Date,
           COUNT(*) OVER (ORDER BY Order_Date) AS running_total
    FROM Orders;
END //
DELIMITER ;
Q39: Top 5 customers by revenue
DELIMITER //
CREATE PROCEDURE sp_top_customers_revenue()
BEGIN
    SELECT c.Customer_Name,
           SUM(b.On_Road_Price) AS total_spent
    FROM Orders o
    JOIN Customer_Master c ON o.Customer_ID = c.Customer_ID
    JOIN Bike_Master b ON o.Model_Code = b.Model_Code
    GROUP BY c.Customer_Name
    ORDER BY total_spent DESC
    LIMIT 5;
END //
DELIMITER ;
Q40: Bike with most on-time deliveries
DELIMITER //
CREATE PROCEDURE sp_best_ontime_bike()
BEGIN
    SELECT b.Bike_Model, COUNT(*) AS ontime_count
    FROM Orders o
    JOIN Bike_Master b ON o.Model_Code = b.Model_Code
    WHERE o.Actual_Delivery_Date <= o.Expected_Delivery_Date
    GROUP BY b.Bike_Model
    ORDER BY ontime_count DESC
    LIMIT 1;
END //
DELIMITER ;
CALL sp_total_orders();
CALL sp_unique_dealers();
CALL sp_orders_per_dealer();
CALL sp_distinct_models_ordered();
CALL sp_customers_ordered_chennai();
CALL sp_incomplete_orders();
CALL sp_orders_by_year(2024);
CALL sp_expected_delivery_jan_2024();
CALL sp_dealer_orders_desc();
CALL sp_repeat_customers();
CALL sp_pending_orders();
CALL sp_top_5_models();
CALL sp_customers_madurai();
CALL sp_orders_per_month_2024();
CALL sp_most_recent_order();
CALL sp_delivery_duration();
CALL sp_delayed_orders();
CALL sp_orders_with_dealer();
CALL sp_same_model_repeat();
CALL sp_orders_by_category();
CALL sp_avg_delivery_by_model();
CALL sp_delivery_status();
CALL sp_revenue_per_model();
CALL sp_rank_models();
CALL sp_running_total_orders();
CALL sp_top_customers_revenue();
CALL sp_best_ontime_bike();


