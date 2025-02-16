-----------------------------------------------------------------------------------------
-- Name: Jamie Lau
-- Date: 2/8/2025
-- Project: Database Engineer Capstone - All SQL scripts

-- Module 2
-- Pre-requisite: Insert Data
--
-- Adding sales reports:
-- Exercise 1: Create a virtual table to summarize data [m2_1]
-- Exercise 2: Create optimized queries to manage and analyze data [m2_2]
--
-- Table booking system:
-- Exercise 3: Create SQL queries to check available bookings based on user input [m2_3]
-- Exercise 4: Create SQL queries to add and update bookings [m2_4]

-----------------------------------------------------------------------------------------
-- Prerequisite: 
-- m2_1: Insert Data into Customer, MenuItems, Menus, Orders
-- m2_3: Insert into Staff and Bookings Tables
-- m2_4: Insert into Address and Delivery Tables
-----------------------------------------------------------------------------------------

-- Use littlelemondb database
use littlelemondb;

----------------------------------------------------------------------
-- m2_1: Insert Data into Customer, MenuItems, Menus and Orders Tables
----------------------------------------------------------------------

INSERT INTO Customer (CustomerID, FullName, Phone, Email) VALUES
(1, 'Wei Ling', '(949)654-3211', 'wei.li@hotmail.com'),
(2, 'Emily Chen', '(347)765-4322', 'ying.chen@yahoo.com'),
(3, 'Akula Sharma', '(901)876-5433', 'akula.sharma@outlook.com'),
(4, 'Obula Singh', '(785)987-6544', 'obula.singh@hotmail.com'),
(5, 'Ali Mohamad', '(405)789-0125', 'mali@yahoo.com'),
(6, 'Ahmad Hussein', '(650)890-1236', 'ahmad.hussein@outlook.com'),
(7, 'Michael Johnson', '(323)901-2347', 'michael.johnson@hotmail.com'),
(8, 'Sarah Smith', '(626)012-3458', 'sarah.smith@yahoo.com');

INSERT INTO MenuItems (ItemsID, Starter, Course, Drink, Dessert) VALUES
(201, 'Spring Roll', 'Sesame Chicken', 'Jasmine Tea', 'Pineapple Cookies'),
(202, 'Roti Canai', 'Rendang', 'Teh Tarik', 'Bubur Cha Cha'),
(203, 'Chicken Kebab', 'Butter Chicken', 'Lassi', 'Gulab Jamun'),
(204, 'Fries', 'Southern Chicken Burger', 'Cola', 'Apple Pie'),
(205, 'Shrimp Roll', 'Tofu', 'Lemon Tea', 'Mango Pudding'),
(206, 'Chicken Satay', 'Nasi Lemak', 'Ice Kacang', 'Layer Cake'),
(207, 'Pani Puri', 'Paneer Masala', 'Lassi', 'Gajar Halwa'),
(208, 'Veggies', 'BBQ Ribs', 'Lemonade', 'Ice Cream');

INSERT INTO Menus (MenuID, MenuName, Cuisine, ItemsID) VALUES
(101, 'Fortune Meal', 'Chinese', 201),
(102, 'Layang Layang', 'Malay', 202),
(103, 'Royal Meal', 'Indian', 203),
(104, 'Burger Set', 'US', 204),
(105, 'Panda Meal', 'Chinese', 205),
(106, 'Hibiscus Set', 'Malay', 206),
(107, 'Spice Meal', 'Indian', 207),
(108, 'Western Set', 'US', 208);

INSERT INTO Orders (orderID, OrderDate, CustomerID, MenuID, Quantity, TotalCost) VALUES
(1, '2023-02-01', 1, 101, 5, 250.00),
(2, '2023-02-01', 2, 102, 1, 50.00),
(3, '2023-02-02', 3, 103, 3, 150.50),
(4, '2023-02-02', 4, 104, 2, 120.00),
(5, '2023-02-03', 5, 105, 1, 45.50),
(6, '2023-02-03', 6, 106, 2, 135.00),
(7, '2023-02-04', 7, 107, 1, 55.00),
(8, '2023-02-04', 8, 108, 3, 175.00);

--------------------------------------------------------------
-- m2_3: Insert into Staff and Bookings Tables
--------------------------------------------------------------

INSERT INTO Staff (StaffID, FullName, Role, Salary) VALUES
(1, 'Mario Gollini', 'Manager', 70000),
(2, 'Adrian Gollini','Assistant Manager', 65000),
(3,'Giorgos Dioudis','Head Chef', 50000),
(4,'Fatma Kaya','Assistant Chef', 45000),
(5,'Elena Salvai','Head Waiter', 40000),
(6,'John Millar','Receptionist', 35000);

INSERT INTO Bookings (BookingID, BookingDate, CustomerID, TableNo, StaffID) VALUES
(1, '2022-10-10', 1, 5, 1),
(2, '2022-11-12', 3, 3, 1), 
(3, '2022-10-11', 2, 2, 3),
(4, '2022-10-13', 1, 2, 4);

---------------------------------------------------------------
-- m2_4: Insert into Address and Delivery Tables
---------------------------------------------------------------

INSERT INTO Address (AddressID, Street, City, State, PostalCode) VALUES
(1, '123 Main St', 'Irvine', 'CA', '92602'),
(2, '456 Oak St', 'Brooklyn', 'NY', '11201'),
(3, '789 Pine St', 'Memphis', 'TN', '38001'),
(4, '101 Creek St', 'Topeka', 'KS', '66101'),
(6, '303 Redwood St', 'San Mateo', 'CA', '94401'),
(7, '404 Birch St', 'Los Angeles', 'CA', '90001'),
(8, '505 Elm St', 'Pasadena', 'CA', '91101');

INSERT INTO Delivery (DeliveryID, DeliveryDate, OrderID, AddressID, DeliveryStatus) VALUES
(1, '2023-02-01', 1, 1, 'Delivered'),
(2, '2023-02-01', 2, 2, 'Delivered'),
(3, '2023-02-02', 3, 3, 'Delivered'),
(4, '2023-02-02', 4, 4, 'Delivered'),
(6, '2023-02-04', 6, 6, 'Delivered'),
(7, '2023-02-04', 7, 7, 'Delivered'),
(8, '2023-02-05', 8, 8, 'Delivered');

--------------------------------------------------------------------------
-- Module 2 - Exercise 1: Create a virtual table to summarize data (m2_1)
--------------------------------------------------------------------------

-- m2_1 Task 1: Create a virtual table / OrdersView

CREATE VIEW OrdersView AS
SELECT OrderID, Quantity, TotalCost Cost FROM Orders
WHERE Quantity > 2;

SELECT * FROM OrdersView;

-- m2_1 Task 2: Select from 4 tables on all customers with orders that cost more than $150

SELECT c.CustomerID, c.FullName, o.OrderID, o.TotalCost Cost, m.MenuName, mi.Course CourseName
FROM Orders o INNER JOIN Customer c USING (CustomerID)
INNER JOIN Menus m USING (MenuID)
INNER JOIN MenuItems mi USING (ItemsID)
WHERE o.TotalCost > 150
ORDER BY o.TotalCost; 

-- m2_1 Task 3: Inner and Query - Select to find all menu items for which more than 2 orders have been placed

SELECT MenuName FROM Menus
WHERE MenuID = ANY (SELECT MenuID FROM Orders WHERE Quantity > 2);

------------------------------------------------------------------------------------
-- Module 2 - Exercise 2: Create optimized queries to manage and analyze data (m2_2)
------------------------------------------------------------------------------------

-- m2_2 Task 1: Create a procedure to displays the maximum ordered quantity in the Orders table

DROP PROCEDURE GetMaxQuantity;

CREATE PROCEDURE GetMaxQuantity()
SELECT MAX(Quantity) AS "Max Quantity in Order"
FROM Orders;

CALL GetMaxQuantity();


-- m2_2 Task 2: Create a prepared statement GetOrderDetail to get order details

PREPARE GetOrderDetail FROM 'select OrderID, Quantity, TotalCost from Orders
where CustomerID = ?';

set @id = 1;
EXECUTE GetOrderDetail USING @id;


-- m2_2 Task 3: Create a stored procedure CancelOrder to delete an order record based on the user input of the order id 

SELECT * FROM Orders;

DROP PROCEDURE CancelOrder;
 
DELIMITER //
CREATE PROCEDURE CancelOrder(order_id INT)
BEGIN
    -- Variable to count rows deleted
    DECLARE i INT;

    -- SQL statement to delete Orders based on 
	DELETE FROM Orders
	WHERE OrderID = order_id;

	-- Number of rows deleted
	SET i = ROW_COUNT();
    
    -- Confirmation of order cancellation
    IF i > 0 THEN
		SELECT CONCAT('Order ', order_id, ' is cancelled') AS Confirmation;
	Else
		SELECT 'No OrderID found' AS Confirmation;
	End if;
END//
DELIMITER ;

CALL CancelOrder(5);

---------------------------------------------------------------------------------------------------
-- Module 2 - Exercise 3: Create SQL queries to check available bookings based on user input (m2_3)
---------------------------------------------------------------------------------------------------

-- m2_3 Task 1: Refer to Insert into Bookings (part above), and select from Bookings

SELECT BookingID, BookingDate, TableNo TableNumber, CustomerID FROM Bookings;


-- m2_3 Task 2: Create a stored CheckBooking procedure to check whether a table in restaurant is already booked 

DROP PROCEDURE CheckBooking;

DELIMITER //
CREATE PROCEDURE CheckBooking(booking_date DATE, table_number INT)
BEGIN
	DECLARE count_booked INT;
	
    SELECT count(*) into count_booked 
    FROM Bookings
	WHERE BookingDate = booking_date
    AND TableNo = table_number;
    
    IF count_booked > 0 THEN
		SELECT CONCAT('Table ', table_number, ' is already booked') As "Booking status";
	ELSE
		SELECT CONCAT('Table ', table_number, ' is not booked') As "Booking status";
	END IF;
END //
Delimiter ;

call CheckBooking("2022-11-12",3);
call CheckBooking("2022-11-12",4);


-- m2_3 Task 3: Create a new procedure AddValidBooking, use transaction statement to perform a rollback 
--              if customer reserves a table that's already booked under another name 

-- Enable AUTO_INCREMENT for BookingID field
ALTER TABLE Bookings
MODIFY COLUMN BookingID INT AUTO_INCREMENT;

-- Check if autocommit is on; 0 is off
SELECT @@autocommit;

-- Disable autocommit, so can Start a transaction, rollback or commit
SET autocommit = 0;

DROP PROCEDURE IF EXISTS AddValidBooking;

DELIMITER //
CREATE PROCEDURE AddValidBooking(booking_date DATE, table_number INT)
BEGIN
	DECLARE count_booked INT;
	
    START TRANSACTION;
    
    -- Query if a table is already booked
    SELECT COUNT(*) into count_booked 
    FROM Bookings
	WHERE BookingDate = booking_date
    AND TableNo = table_number;

	-- Insert into Bookings.  No CustomerID and StaffID in the exercise requirement, so use 1 for both:
	INSERT INTO Bookings (BookingDate, CustomerID, TableNo, StaffID) VALUES (booking_date, 1, table_number, 1);
        
    -- Check if table is already booked, rollback or commit
    IF count_booked > 0 THEN
		SELECT CONCAT('Table ', table_number, ' is already booked - booking cancelled') As "Booking status";
		ROLLBACK;
	ELSE
		SELECT CONCAT('Table ', table_number, ' is available - booking confirmed') As "Booking status";
        COMMIT;
	END IF;
END //
Delimiter ;

call AddValidBooking("2022-12-17",6);

SELECT * FROM Bookings;

-------------------------------------------------------------------------------
-- Module 2 - Exercise 4: Create SQL queries to add and update bookings (m2_4)
-------------------------------------------------------------------------------

-- m2_4 Task 1: Create a new procedure AddBooking to add a new table booking record 

DROP PROCEDURE IF EXISTS AddBooking;

Delimiter //
CREATE PROCEDURE AddBooking(booking_id INT, customer_id INT, table_number INT, booking_date DATE) 
BEGIN
	-- Insert into Bookings.  No StaffID in the exercise requirement, so use 6:
	INSERT INTO Bookings(BookingID, BookingDate, CustomerID, TableNo, StaffID) VALUES 
    (booking_id, booking_date, customer_id, table_number, 6); 
    COMMIT;
	SELECT "New booking added" As "Confirmation";
END //
Delimiter ;

CALL AddBooking(9, 3, 4, "2022-12-30");

SELECT * FROM Bookings;

DELETE FROM Bookings where BookingID = 9;

-- m2_4 Task 2: Create a new procedure UpdateBooking to update existing bookings in the booking table

DROP PROCEDURE IF EXISTS UpdateBooking;

Delimiter //
CREATE PROCEDURE UpdateBooking(booking_id INT, booking_date DATE) 
BEGIN
	-- Update Bookings
	UPDATE Bookings
    SET BookingDate = booking_date
    WHERE BookingID = booking_id;
    COMMIT;
	SELECT CONCAT('Booking ', booking_id, ' updated') As "Confirmation";
END //
Delimiter ;

CALL UpdateBooking(9, "2022-12-17");

SELECT * FROM Bookings;

-- m2_4 Task 3: Create a new procedure called CancelBooking to cancel or remove a booking

DROP PROCEDURE IF EXISTS CancelBooking;

Delimiter //
CREATE PROCEDURE CancelBooking(booking_id INT) 
BEGIN
	-- Delete Bookings
	Delete from Bookings
    WHERE BookingID = booking_id;
    COMMIT;
	SELECT CONCAT('Booking ', booking_id, ' cancelled') As "Confirmation";
END //
Delimiter ;

CALL CancelBooking(9);

SELECT * FROM Bookings;

----------------------------------------------------------------
-- m2_4: Additionally, create insert, update and delete triggers
----------------------------------------------------------------

CREATE TABLE Notifications (NotificationID INT AUTO_INCREMENT, Notification VARCHAR(255), 
DateTime TIMESTAMP NOT NULL, PRIMARY KEY(NotificationID));

-- Trigger to notify the insert of booking
DELIMITER //
CREATE TRIGGER NotifyBookingInsert
AFTER INSERT
ON Bookings FOR EACH ROW
BEGIN
		INSERT INTO Notifications(notification, datetime) VALUES 
		(CONCAT('The Booking with a BookingID ', new.BookingID, ' was inserted'), NOW());
END //
DELIMITER ;

-- Trigger to notify the update of booking
DELIMITER //
CREATE TRIGGER NotifyBookingUpdate
AFTER UPDATE
ON Bookings FOR EACH ROW
BEGIN
		INSERT INTO Notifications(notification, datetime) VALUES 
		(CONCAT('The Booking with a BookingID ', new.BookingID, ' was updated'), NOW());
END //
DELIMITER ;

-- Trigger to notify the delete of booking
DELIMITER //
CREATE TRIGGER NotifyBookingDelete
AFTER DELETE
ON Bookings FOR EACH ROW
BEGIN
		INSERT INTO Notifications(notification, datetime) VALUES 
		(CONCAT('The Booking with a BookingID ', old.BookingID, ' was deleted'), NOW());
END //
DELIMITER ;

SHOW TRIGGERS;
SELECT * FROM Notifications;

TRUNCATE Notifications;
DROP TRIGGER NotifyBookingInsert;
DROP TRIGGER NotifyBookingUpdate;
DROP TRIGGER NotifyBookingDelete;

