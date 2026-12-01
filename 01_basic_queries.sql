text/SQL
-- ==========================================
-- SQL Claims & Payment Support Project
-- File: 01_basic_queries.sql
-- Purpose: Basic data retrieval
-- Database: claims_payment
-- ==========================================

-- 1. Retrieve all customer records
SELECT * FROM customers;

-- 2. Retrieve all claim records
SELECT * FROM claims;

-- 3. Retrieve all payment records
SELECT * FROM payments;

-- 4. Retrieve customer details
SELECT customer_id, customer_name, email, phone
FROM customers;

-- 5. Retrieve claim details
SELECT claim_id, customer_id, claim_date, claim_amount, claim_status
FROM claims;

-- 6. Retrieve payment details
SELECT payment_id, claim_id, payment_date, payment_amount, payment_status
FROM payments;

-- 7. Retrieve first five customer records
SELECT * FROM customers
LIMIT 5;

-- 8. Retrieve first five claim records
SELECT * FROM claims
LIMIT 5;

-- 9. Retrieve first five payment records
SELECT * FROM payments
LIMIT 5;
