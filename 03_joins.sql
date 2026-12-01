-- ==========================================
-- SQL Claims & Payment Support Project
-- File: 03_joins.sql
-- Purpose: Joining relational tables
-- Database: claims_payment
-- ==========================================

-- 1. Retrieve claims along with customer names
SELECT cu.customer_name, c.claim_id, c.claim_amount, c.claim_status
FROM customers AS cu
INNER JOIN claims AS c
ON cu.customer_id = c.customer_id;

-- 2. Retrieve all customers and their claims
SELECT cu.customer_name, c.claim_id, c.claim_amount, c.claim_status
FROM customers AS cu
LEFT JOIN claims AS c
ON cu.customer_id = c.customer_id;

-- 3. Retrieve claims along with payment details
SELECT c.claim_id, c.claim_amount, p.payment_amount, p.payment_status
FROM claims AS c
INNER JOIN payments AS p
ON c.claim_id = p.claim_id;

-- 4. Retrieve all claims including claims without payment records
SELECT c.claim_id, c.claim_amount, c.claim_status,
       p.payment_id, p.payment_amount, p.payment_status
FROM claims AS c
LEFT JOIN payments AS p
ON c.claim_id = p.claim_id;

-- 5. Retrieve customer, claim and payment details
SELECT cu.customer_name, c.claim_id, c.claim_amount,
       p.payment_amount, p.payment_status
FROM customers AS cu
LEFT JOIN claims AS c
ON cu.customer_id = c.customer_id
LEFT JOIN payments AS p
ON c.claim_id = p.claim_id;

-- 6. Identify claims with no payment record
SELECT c.claim_id, c.customer_id, c.claim_amount, c.claim_status
FROM claims AS c
LEFT JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE p.payment_id IS NULL;

-- 7. Identify claims with missing customer records
SELECT c.claim_id, c.customer_id, c.claim_amount, c.claim_status
FROM claims AS c
LEFT JOIN customers AS cu
ON c.customer_id = cu.customer_id
WHERE cu.customer_id IS NULL;

-- 8. Retrieve Approved claims with Failed payments
SELECT c.claim_id, c.claim_amount, p.payment_amount, p.payment_status
FROM claims AS c
INNER JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE c.claim_status = 'Approved'
AND p.payment_status = 'Failed';

-- 9. Retrieve claims where payment amount is less than claim amount
SELECT c.claim_id, c.claim_amount, p.payment_amount, p.payment_status
FROM claims AS c
INNER JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE p.payment_amount < c.claim_amount;

-- 10. Retrieve claims where payment amount exceeds claim amount
SELECT c.claim_id, c.claim_amount, p.payment_amount, p.payment_status
FROM claims AS c
INNER JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE p.payment_amount > c.claim_amount;

-- 11. Retrieve Approved claims with Partial or Failed payments
SELECT c.claim_id, c.claim_amount, p.payment_amount, p.payment_status
FROM claims AS c
INNER JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE c.claim_status = 'Approved'
AND p.payment_status IN ('Partial', 'Failed');
