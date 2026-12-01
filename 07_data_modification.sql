-- ==========================================
-- SQL Claims & Payment Support Project
-- File: 07_data_modification.sql
-- Purpose: Data modification and transaction practice
-- Database: claims_payment
-- ==========================================

-- 1. Update claim status
-- UPDATE claims
-- SET claim_status = 'Approved'
-- WHERE claim_id = 101;

-- 2. Update claim amount
-- UPDATE claims
-- SET claim_amount = 2500
-- WHERE claim_id = 106;

-- 3. Update multiple records using a condition
-- UPDATE claims
-- SET claim_status = 'Approved'
-- WHERE claim_status = 'Pending';

-- 4. Delete a specific claim record
-- DELETE FROM claims
-- WHERE claim_id = 108;

-- 5. Delete records matching a condition
-- DELETE FROM claims
-- WHERE claim_status = 'Cancelled';

-- 6. Start a transaction
-- START TRANSACTION;

-- 7. Roll back changes
-- ROLLBACK;

-- 8. Commit changes
-- COMMIT;
