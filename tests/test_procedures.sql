-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

-- Test 1: Record Contribution (Normal)
EXEC record_contribution(68376899, 15000);

-- Test 2: Apply Bonus (IN OUT parameter)
DECLARE
    v_amount NUMBER := 10000;
BEGIN
    apply_savings_bonus(v_amount, 0.05);
    DBMS_OUTPUT.PUT_LINE('Bonus result: ' || v_amount);
END;
/

-- Test 3: Get Member Summary (OUT parameters)
DECLARE
    v_loans NUMBER;
    v_savings NUMBER;
BEGIN
    get_member_loan_summary(68376899, v_loans, v_savings);
    DBMS_OUTPUT.PUT_LINE('Total Loans: ' || v_loans || ', Total Savings: ' || v_savings);
END;
/

-- Test 4: Invalid Contribution (Negative amount should fail)
EXEC record_contribution(68376899, -500);
