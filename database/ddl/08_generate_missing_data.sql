-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

ALTER SESSION SET CONTAINER = g1_20251sen321_joshua_ikimina_db;

-- 1. Generate CONTRIBUTIONS (Savings)
-- We will insert a savings contribution of 10% of their annual income for every member.
INSERT INTO CONTRIBUTIONS (contribution_id, member_id, amount_saved, contribution_date)
SELECT 
    ROWNUM, 
    member_id, 
    ROUND(annual_income * 0.10, 2), 
    SYSDATE - ROUND(DBMS_RANDOM.VALUE(1, 30)) -- Random date in the last 30 days
FROM MEMBERS;

-- 2. Generate REPAYMENTS
-- For every loan that is 'Fully Paid', we will insert a repayment record for the full loan amount.
INSERT INTO REPAYMENTS (repayment_id, loan_id, amount_paid, payment_date)
SELECT 
    ROWNUM, 
    loan_id, 
    loan_amount, 
    SYSDATE - ROUND(DBMS_RANDOM.VALUE(1, 30))
FROM LOANS
WHERE loan_status = 'Fully Paid';

-- 3. Verify the counts
SELECT COUNT(*) AS total_contributions FROM CONTRIBUTIONS;
SELECT COUNT(*) AS total_repayments FROM REPAYMENTS;

COMMIT;
