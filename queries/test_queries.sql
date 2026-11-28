-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

ALTER SESSION SET CONTAINER = g1_20251sen321_joshua_ikimina_db;

-- ==========================================
-- 1. JOINS (Inner and Left Join)
-- ==========================================
-- Show loan details along with the member's name
SELECT l.loan_id, m.first_name, m.last_name, l.loan_amount, l.loan_status
FROM LOANS l
JOIN MEMBERS m ON l.member_id = m.member_id
FETCH FIRST 5 ROWS ONLY;

-- ==========================================
-- 2. GROUP BY (Summary)
-- ==========================================
-- Count how many loans exist for each status and sum their total amounts
SELECT loan_status, COUNT(*) AS total_loans, SUM(loan_amount) AS total_amount
FROM LOANS
GROUP BY loan_status;

-- ==========================================
-- 3. SUBQUERY
-- ==========================================
-- Find members whose annual income is higher than the average income of all members
SELECT member_id, first_name, last_name, annual_income
FROM MEMBERS
WHERE annual_income > (SELECT AVG(annual_income) FROM MEMBERS)
FETCH FIRST 5 ROWS ONLY;

-- ==========================================
-- 4. VIEWS
-- ==========================================
-- Query the Reporting View
SELECT * FROM vw_loan_details FETCH FIRST 5 ROWS ONLY;

-- Query the Summary View
SELECT * FROM vw_member_totals FETCH FIRST 5 ROWS ONLY;

-- Query the Protected View
SELECT * FROM vw_active_loans FETCH FIRST 5 ROWS ONLY;
