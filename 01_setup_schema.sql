-- =====================================================
-- STEP 1: Database & Table Setup
-- Run this ENTIRE script first (select all, then execute)
-- =====================================================

DROP DATABASE IF EXISTS support_sim_db;
CREATE DATABASE support_sim_db;
USE support_sim_db;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    product_name VARCHAR(100),
    order_date DATE,
    amount DECIMAL(10,2),
    status VARCHAR(20)
);

DELIMITER $$
CREATE PROCEDURE GenerateOrders()
BEGIN
    DECLARE i INT DEFAULT 0;
    WHILE i < 10000 DO
        INSERT INTO Orders (customer_name, product_name, order_date, amount, status)
        VALUES (
            CONCAT('Customer', i),
            CONCAT('Product', FLOOR(RAND()*50)),
            DATE_ADD('2023-01-01', INTERVAL FLOOR(RAND()*500) DAY),
            ROUND(RAND()*10000, 2),
            ELT(FLOOR(RAND()*3)+1, 'Pending', 'Completed', 'Cancelled')
        );
        SET i = i + 1;
    END WHILE;
END$$
DELIMITER ;

CALL GenerateOrders();

-- Verify: should return 10000
SELECT COUNT(*) AS total_rows FROM Orders;
