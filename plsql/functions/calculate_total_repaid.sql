
-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE FUNCTION calculate_total_repaid (p_loan_id IN NUMBER) RETURN NUMBER AS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(amount_paid),0) INTO v_total FROM REPAYMENTS WHERE loan_id = p_loan_id;
    RETURN v_total;
END;
/
