-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

ALTER SESSION SET CONTAINER = g1_20251sen321_joshua_ikimina_db;

-- Test 1: Primary Key Violation (Try to insert a duplicate group_id)
-- EXPECTED ERROR: ORA-00001: unique constraint (PK_GROUPS) violated
INSERT INTO GROUPS (group_id, group_name, location) 
VALUES (1, 'Duplicate Group', 'Kigali');

-- Test 2: Check Constraint Violation (Try to insert negative loan amount)
-- EXPECTED ERROR: ORA-02290: check constraint (CK_LOAN_AMOUNT) violated
INSERT INTO LOANS (loan_id, member_id, loan_amount, interest_rate, loan_status)
VALUES (99999, 3600, -500, 10.5, 'Current');

-- Test 3: Foreign Key Violation (Try to insert a loan for a member that doesn't exist)
-- EXPECTED ERROR: ORA-02291: integrity constraint (FK_LOAN_MEMBER) violated - parent key not found
INSERT INTO LOANS (loan_id, member_id, loan_amount, interest_rate, loan_status)
VALUES (88888, 9999999, 1000, 10.5, 'Current');
