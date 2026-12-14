-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

-- Test 1: Trigger blocks defaulter loan
INSERT INTO LOANS (loan_id, member_id, loan_amount, interest_rate, loan_status)
VALUES (99999, 68376899, 5000, 10, 'Current');

-- Test 2: Approve non-existent loan (should raise custom error)
EXEC approve_loan(123456789, 'Current');
