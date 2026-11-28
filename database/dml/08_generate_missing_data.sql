-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

ALTER SESSION SET CONTAINER = g1_20251sen321_joshua_ikimina_db;

-- 1. Generate CONTRIBUTIONS (Savings)
-- We insert a savings contribution for every member.
INSERT INTO CONTRIBUTIONS (contribution_id, member_id, amount_saved, contribution_date)
SELECT 
    ROWNUM, 
    member_id, 
    ROUND(annual_income * 0.10, 2), 
    SYSDATE - ROUND(DBMS_RANDOM.VALUE(1, 30)) 
FROM MEMBERS;

-- 2. Generate REPAYMENTS
-- We insert a repayment record for every 'Fully Paid' loan.
INSERT INTO REPAYMENTS (repayment_id, loan_id, amount_paid, payment_date)
SELECT 
    ROWNUM, 
    loan_id, 
    loan_amount, 
    SYSDATE - ROUND(DBMS_RANDOM.VALUE(1, 30))
FROM LOANS
WHERE loan_status = 'Fully Paid';

COMMIT;
