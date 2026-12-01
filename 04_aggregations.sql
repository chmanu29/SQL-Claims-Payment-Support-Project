-- ==========================================
-- SQL Claims & Payment Support Project
-- File: 04_aggregations.sql
-- Purpose: Aggregate and summarize data
-- Database: claims_payment
-- ==========================================

-- 1. Count claims by status
SELECT claim_status, COUNT(*) AS total_claims
FROM claims
GROUP BY claim_status;

-- 2. Calculate total claim amount by status
SELECT claim_status, SUM(claim_amount) AS total_claim_amount
FROM claims
GROUP BY claim_status;

-- 3. Retrieve statuses where total claim amount exceeds 5000
SELECT claim_status, SUM(claim_amount) AS total_claim_amount
FROM claims
GROUP BY claim_status
HAVING SUM(claim_amount) > 5000;

-- 4. Retrieve statuses having more than two claims
SELECT claim_status, COUNT(*) AS total_claims
FROM claims
GROUP BY claim_status
HAVING COUNT(*) > 2;

-- 5. Calculate total payment amount by payment status
SELECT payment_status, SUM(payment_amount) AS total_payment_amount
FROM payments
GROUP BY payment_status;

-- 6. Count payments by payment status
SELECT payment_status, COUNT(*) AS total_payments
FROM payments
GROUP BY payment_status;

-- 7. Calculate total claim amount for each customer
SELECT cu.customer_id, cu.customer_name,
       SUM(c.claim_amount) AS total_claim_amount
FROM customers AS cu
INNER JOIN claims AS c
ON cu.customer_id = c.customer_id
GROUP BY cu.customer_id, cu.customer_name;

-- 8. Count claims submitted by each customer
SELECT cu.customer_id, cu.customer_name,
       COUNT(c.claim_id) AS total_claims
FROM customers AS cu
LEFT JOIN claims AS c
ON cu.customer_id = c.customer_id
GROUP BY cu.customer_id, cu.customer_name;

-- 9. Calculate total payment amount for each claim
SELECT claim_id, SUM(payment_amount) AS total_payment_amount
FROM payments
GROUP BY claim_id;

-- 10. Calculate total payments received across all records
SELECT SUM(payment_amount) AS total_payment_amount
FROM payments;

-- 11. Count all claim records
SELECT COUNT(*) AS total_claim_records
FROM claims;

-- 12. Calculate average claim amount
SELECT AVG(claim_amount) AS average_claim_amount
FROM claims;
