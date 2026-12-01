-- ==========================================
-- SQL Claims & Payment Support Project
-- File: 05_subqueries.sql
-- Purpose: Subquery-based data analysis
-- Database: claims_payment
-- ==========================================

-- 1. Retrieve claims with amount greater than average claim amount
SELECT *
FROM claims
WHERE claim_amount > (
    SELECT AVG(claim_amount)
    FROM claims
);

-- 2. Retrieve the claim with the highest claim amount
SELECT *
FROM claims
WHERE claim_amount = (
    SELECT MAX(claim_amount)
    FROM claims
);

-- 3. Retrieve claims with amount below average claim amount
SELECT *
FROM claims
WHERE claim_amount < (
    SELECT AVG(claim_amount)
    FROM claims
);

-- 4. Retrieve claims belonging to Amit Sharma
SELECT *
FROM claims
WHERE customer_id = (
    SELECT customer_id
    FROM customers
    WHERE customer_name = 'Amit Sharma'
);

-- 5. Retrieve claims belonging to Neha Verma
SELECT *
FROM claims
WHERE customer_id = (
    SELECT customer_id
    FROM customers
    WHERE customer_name = 'Neha Verma'
);

-- 6. Retrieve customers having more than one claim
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM claims
    GROUP BY customer_id
    HAVING COUNT(*) > 1
);

-- 7. Retrieve customers who have no claims
SELECT *
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM claims
    WHERE customer_id IS NOT NULL
);
