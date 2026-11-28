-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

ALTER SESSION SET CONTAINER = g1_20251sen321_joshua_ikimina_db;

-- 1. Insert a default group
INSERT INTO GROUPS (group_id, group_name, location) 
VALUES (1, 'Kigali Central Ikimina', 'Nyarugenge');

-- 2. Insert into MEMBERS (Parent table)
INSERT INTO MEMBERS (member_id, group_id, first_name, last_name, annual_income)
SELECT DISTINCT 
    TO_NUMBER(member_id), 
    1, 
    'Unknown', 
    'Unknown', 
    TO_NUMBER(annual_inc)
FROM STAGING_LOANS
WHERE annual_inc IS NOT NULL;

-- 3. Insert into LOANS (Child table)
INSERT INTO LOANS (loan_id, member_id, loan_amount, interest_rate, loan_status)
SELECT 
    TO_NUMBER(id), 
    TO_NUMBER(member_id), 
    TO_NUMBER(loan_amnt), 
    TO_NUMBER(int_rate), 
    loan_status
FROM STAGING_LOANS
WHERE loan_status IN ('Fully Paid', 'Current', 'Charged Off');

COMMIT;
