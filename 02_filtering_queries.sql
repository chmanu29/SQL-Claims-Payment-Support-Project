-- ==========================================
-- SQL Claims & Payment Support Project
-- File: 02_filtering_queries.sql
-- Purpose: Filtering, conditions and sorting
-- Database: claims_payment
-- ==========================================

-- 1. Retrieve claims with Approved status
SELECT *
FROM claims
WHERE claim_status = 'Approved';

-- 2. Retrieve claims with Pending status
SELECT *
FROM claims
WHERE claim_status = 'Pending';

-- 3. Retrieve claims with Rejected status
SELECT *
FROM claims
WHERE claim_status = 'Rejected';

-- 4. Retrieve claims above 2000
SELECT *
FROM claims
WHERE claim_amount > 2000;

-- 5. Retrieve claims between 1000 and 3000
SELECT *
FROM claims
WHERE claim_amount BETWEEN 1000 AND 3000;

-- 6. Retrieve claims submitted after 15 September 2026
SELECT *
FROM claims
WHERE claim_date > '2026-09-15';

-- 7. Retrieve Pending claims submitted before 15 September 2026
SELECT *
FROM claims
WHERE claim_status = 'Pending'
AND claim_date < '2026-09-15';

-- 8. Retrieve claims with Approved or Pending status
SELECT *
FROM claims
WHERE claim_status IN ('Approved', 'Pending');

-- 9. Retrieve claims excluding Rejected status
SELECT *
FROM claims
WHERE claim_status NOT IN ('Rejected');

-- 10. Retrieve claims with NULL status
SELECT *
FROM claims
WHERE claim_status IS NULL;

-- 11. Retrieve claims with non-NULL status
SELECT *
FROM claims
WHERE claim_status IS NOT NULL;

-- 12. Retrieve claims sorted by amount in descending order
SELECT *
FROM claims
ORDER BY claim_amount DESC;

-- 13. Retrieve claims sorted by date in ascending order
SELECT *
FROM claims
ORDER BY claim_date ASC;

-- 14. Retrieve payment records with Failed status
SELECT *
FROM payments
WHERE payment_status = 'Failed';

-- 15. Retrieve payment records with Partial status
SELECT *
FROM payments
WHERE payment_status = 'Partial';

-- 16. Retrieve payment records with Paid status
SELECT *
FROM payments
WHERE payment_status = 'Paid';

-- 17. Retrieve payments with amount greater than 1000
SELECT *
FROM payments
WHERE payment_amount > 1000;

-- 18. Retrieve payment records sorted by amount descending
SELECT *
FROM payments
ORDER BY payment_amount DESC;

-- 19. Retrieve customers whose name starts with A
SELECT *
FROM customers
WHERE customer_name LIKE 'A%';

-- 20. Retrieve customers whose name contains Sharma
SELECT *
FROM customers
WHERE customer_name LIKE '%Sharma%';

-- 21. Retrieve customer records with NULL email
SELECT *
FROM customers
WHERE email IS NULL;
