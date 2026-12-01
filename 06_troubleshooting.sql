-- ==========================================
-- SQL Claims & Payment Support Project
-- File: 06_troubleshooting.sql
-- Purpose: Application Support investigations
-- Database: claims_payment
-- ==========================================

-- 1. Identify claims where payment amount is less than claim amount
SELECT c.claim_id, c.claim_amount, p.payment_amount, p.payment_status
FROM claims AS c
INNER JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE p.payment_amount < c.claim_amount;

-- 2. Identify claims with no payment record
SELECT c.claim_id, c.customer_id, c.claim_amount, c.claim_status
FROM claims AS c
LEFT JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE p.payment_id IS NULL;

-- 3. Identify Approved claims with Failed payments
SELECT c.claim_id, c.claim_status, p.payment_amount, p.payment_status
FROM claims AS c
INNER JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE c.claim_status = 'Approved'
AND p.payment_status = 'Failed';

-- 4. Identify claims with missing customer references
SELECT c.claim_id, c.customer_id, c.claim_amount, c.claim_status
FROM claims AS c
LEFT JOIN customers AS cu
ON c.customer_id = cu.customer_id
WHERE cu.customer_id IS NULL;

-- 5. Identify claims associated with duplicate payment records
SELECT claim_id, COUNT(*) AS payment_record_count
FROM payments
GROUP BY claim_id
HAVING COUNT(*) > 1;

-- 6. Identify negative payment amounts
SELECT *
FROM payments
WHERE payment_amount < 0;

-- 7. Identify payment records with unexpected payment status values
SELECT *
FROM payments
WHERE payment_status NOT IN ('Paid', 'Partial', 'Failed');

-- 8. Identify claims with zero claim amount
SELECT *
FROM claims
WHERE claim_amount = 0;

-- 9. Identify payments with NULL payment status
SELECT *
FROM payments
WHERE payment_status IS NULL;

-- 10. Identify payments exceeding their claim amount
SELECT c.claim_id, c.claim_amount, p.payment_amount, p.payment_status
FROM claims AS c
INNER JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE p.payment_amount > c.claim_amount;

-- 11. Identify claims with missing customer records
SELECT c.claim_id, c.customer_id
FROM claims AS c
LEFT JOIN customers AS cu
ON c.customer_id = cu.customer_id
WHERE cu.customer_id IS NULL;

-- 12. Identify customers with duplicate names
SELECT customer_name, COUNT(*) AS name_count
FROM customers
GROUP BY customer_name
HAVING COUNT(*) > 1;

-- 13. Retrieve Pending claims submitted before 15 September 2026
SELECT *
FROM claims
WHERE claim_status = 'Pending'
AND claim_date < '2026-09-15';

-- 14. Retrieve Rejected claims with Paid payment records
SELECT c.claim_id, c.claim_status, p.payment_amount, p.payment_status
FROM claims AS c
INNER JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE c.claim_status = 'Rejected'
AND p.payment_status = 'Paid';

-- 15. Retrieve Approved claims with Partial or Failed payments
SELECT c.claim_id, c.claim_status, p.payment_amount, p.payment_status
FROM claims AS c
INNER JOIN payments AS p
ON c.claim_id = p.claim_id
WHERE c.claim_status = 'Approved'
AND p.payment_status IN ('Partial', 'Failed');
