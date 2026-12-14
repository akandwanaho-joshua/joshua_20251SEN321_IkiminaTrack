-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

-- Test 1: Calculate total savings
SELECT calculate_total_savings(68376899) AS savings FROM DUAL;

-- Test 2: Get member name (valid member)
SELECT get_member_name(68376899) AS member_name FROM DUAL;

-- Test 3: Get member name (invalid member — should return 'Unknown Member')
SELECT get_member_name(99999999) AS invalid_member_name FROM DUAL;

-- Test 4: Validate loan status
BEGIN
    IF is_valid_loan_status('Fully Paid') THEN
        DBMS_OUTPUT.PUT_LINE('Valid status');
    END IF;
    IF NOT is_valid_loan_status('BadStatus') THEN
        DBMS_OUTPUT.PUT_LINE('Invalid status rejected');
    END IF;
END;
/

-- Test 5: Calculate total repaid for a loan
SELECT calculate_total_repaid(99999) AS total_repaid FROM DUAL;
