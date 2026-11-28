-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

ALTER SESSION SET CONTAINER = g1_20251sen321_joshua_ikimina_db;

-- 1. Compare row counts
SELECT (SELECT COUNT(*) FROM STAGING_LOANS) AS staging_count,
       (SELECT COUNT(*) FROM LOANS) AS final_loans_count
FROM DUAL;

-- 2. Check for orphaned rows (Loans without a member)
SELECT COUNT(*) AS orphaned_loans 
FROM LOANS l 
LEFT JOIN MEMBERS m ON l.member_id = m.member_id 
WHERE m.member_id IS NULL;

-- 3. Verify all constraints are ENABLED and VALIDATED
SELECT constraint_name, constraint_type, status, validated 
FROM user_constraints 
WHERE table_name IN ('MEMBERS', 'LOANS', 'GROUPS', 'CONTRIBUTIONS', 'REPAYMENTS');

-- 4. Test a Join
SELECT l.loan_id, l.loan_amount, m.first_name 
FROM LOANS l 
JOIN MEMBERS m ON l.member_id = m.member_id 
WHERE ROWNUM <= 5;

-- 5. Test a GROUP BY
SELECT loan_status, COUNT(*) AS count, SUM(loan_amount) AS total_amount
FROM LOANS
GROUP BY loan_status;
