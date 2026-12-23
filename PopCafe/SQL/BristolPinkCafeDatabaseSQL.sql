
-- ==========================================
-- PINK CAFE DATABASE
-- Coffee, Croissant, Tea and Cake Sales
-- ==========================================


-- ==========================================
-- DATABASE SETUP
-- ==========================================

-- Create the database if it does not already exist.
CREATE DATABASE IF NOT EXISTS Pink_Cafe;

-- Select the database to use.
USE Pink_Cafe;


-- ==========================================
-- MAIN SALES TABLES
-- These tables store the sales data.
-- ==========================================

-- COFFEE SALES TABLE
CREATE TABLE IF NOT EXISTS CoffeeSales (
    Date DATE PRIMARY KEY,
    Cappuccino INT,
    Americano INT,
    Espresso INT,
    Mocha INT
);


-- CROISSANT SALES TABLE
CREATE TABLE IF NOT EXISTS CroissantSales (
    Date DATE PRIMARY KEY,
    Croissant INT,
    Pain_aux_raisins INT,
    Salmon_salad_bagel INT,
    New_Yorker_bagel INT
);


-- TEA SALES TABLE
CREATE TABLE IF NOT EXISTS TeaSales (
    Date DATE PRIMARY KEY,
    Peach_Tea INT DEFAULT 0,
    Lemon_Tea INT DEFAULT 0,
    Black_Tea INT DEFAULT 0,
    Grape_Tea INT DEFAULT 0
);


-- CAKE SALES TABLE
CREATE TABLE IF NOT EXISTS CakeSales (
    Date DATE PRIMARY KEY,
    Velvet_Cake INT DEFAULT 0,
    Choco_Cake INT DEFAULT 0,
    Orange_Cake INT DEFAULT 0,
    Peanut_Cake INT DEFAULT 0
);


-- ==========================================
-- IMPORT TABLES
-- These staging tables hold data imported from CSV files.
-- They are regular tables and are not automatically emptied.
-- ==========================================

-- COFFEE IMPORT TABLE
CREATE TABLE IF NOT EXISTS CoffeeSales_Import (
    DateText VARCHAR(20),
    Cappuccino INT,
    Americano INT,
    Espresso INT,
    Mocha INT
);


-- CROISSANT IMPORT TABLE
CREATE TABLE IF NOT EXISTS CroissantSales_Import (
    DateText VARCHAR(20),
    Croissant INT,
    Pain_aux_raisins INT,
    Salmon_salad_bagel INT,
    New_Yorker_bagel INT
);


-- TEA IMPORT TABLE
CREATE TABLE IF NOT EXISTS TeaSales_Import (
    DateText VARCHAR(20),
    Peach_Tea INT DEFAULT 0,
    Lemon_Tea INT DEFAULT 0,
    Black_Tea INT DEFAULT 0,
    Grape_Tea INT DEFAULT 0
);


-- CAKE IMPORT TABLE
CREATE TABLE IF NOT EXISTS CakeSales_Import (
    DateText VARCHAR(20),
    Velvet_Cake INT DEFAULT 0,
    Choco_Cake INT DEFAULT 0,
    Orange_Cake INT DEFAULT 0,
    Peanut_Cake INT DEFAULT 0
);


-- ==========================================
-- DATABASE TABLE CHECK
-- ==========================================

-- Display all tables in the Pink_Cafe database.
SHOW TABLES;


-- ==========================================
-- COFFEE DATA IMPORT AND VALIDATION
-- ==========================================

-- Check the number of imported coffee records.
SELECT COUNT(*) AS Coffee_Import_Count
FROM CoffeeSales_Import;


-- Check for invalid coffee dates.
SELECT *
FROM CoffeeSales_Import
WHERE STR_TO_DATE(TRIM(DateText), '%d/%m/%Y') IS NULL;


-- Check for duplicate coffee dates.
SELECT
    STR_TO_DATE(TRIM(DateText), '%d/%m/%Y') AS Sales_Date,
    COUNT(*) AS Duplicate_Count
FROM CoffeeSales_Import
WHERE STR_TO_DATE(TRIM(DateText), '%d/%m/%Y') IS NOT NULL
GROUP BY STR_TO_DATE(TRIM(DateText), '%d/%m/%Y')
HAVING COUNT(*) > 1;


-- Transfer coffee data into the main table.
-- Update existing dates instead of causing duplicate-key errors.
INSERT INTO CoffeeSales
(Date, Cappuccino, Americano, Espresso, Mocha)
SELECT
    STR_TO_DATE(TRIM(DateText), '%d/%m/%Y'),
    Cappuccino,
    Americano,
    Espresso,
    Mocha
FROM CoffeeSales_Import
WHERE STR_TO_DATE(TRIM(DateText), '%d/%m/%Y') IS NOT NULL
ON DUPLICATE KEY UPDATE
    Cappuccino = VALUES(Cappuccino),
    Americano = VALUES(Americano),
    Espresso = VALUES(Espresso),
    Mocha = VALUES(Mocha);


-- ==========================================
-- CROISSANT DATA IMPORT AND VALIDATION
-- ==========================================

-- Check the number of imported croissant records.
SELECT COUNT(*) AS Croissant_Import_Count
FROM CroissantSales_Import;


-- Check for invalid croissant dates.
SELECT *
FROM CroissantSales_Import
WHERE STR_TO_DATE(TRIM(DateText), '%d/%m/%Y') IS NULL;


-- Check for duplicate croissant dates.
SELECT
    STR_TO_DATE(TRIM(DateText), '%d/%m/%Y') AS Sales_Date,
    COUNT(*) AS Duplicate_Count
FROM CroissantSales_Import
WHERE STR_TO_DATE(TRIM(DateText), '%d/%m/%Y') IS NOT NULL
GROUP BY STR_TO_DATE(TRIM(DateText), '%d/%m/%Y')
HAVING COUNT(*) > 1;


-- Transfer croissant data into the main table.
-- Update existing dates instead of causing duplicate-key errors.
INSERT INTO CroissantSales
(Date, Croissant, Pain_aux_raisins, Salmon_salad_bagel, New_Yorker_bagel)
SELECT
    STR_TO_DATE(TRIM(DateText), '%d/%m/%Y'),
    Croissant,
    Pain_aux_raisins,
    Salmon_salad_bagel,
    New_Yorker_bagel
FROM CroissantSales_Import
WHERE STR_TO_DATE(TRIM(DateText), '%d/%m/%Y') IS NOT NULL
ON DUPLICATE KEY UPDATE
    Croissant = VALUES(Croissant),
    Pain_aux_raisins = VALUES(Pain_aux_raisins),
    Salmon_salad_bagel = VALUES(Salmon_salad_bagel),
    New_Yorker_bagel = VALUES(New_Yorker_bagel);


-- ==========================================
-- FINAL DATA VERIFICATION
-- ==========================================

-- Count the final coffee records.
SELECT COUNT(*) AS Total_Coffee_Records
FROM CoffeeSales;


-- Count the final croissant records.
SELECT COUNT(*) AS Total_Croissant_Records
FROM CroissantSales;


-- Display all coffee sales, ordered by date.
SELECT *
FROM CoffeeSales
ORDER BY Date;


-- Display all croissant sales, ordered by date.
SELECT *
FROM CroissantSales
ORDER BY Date;


