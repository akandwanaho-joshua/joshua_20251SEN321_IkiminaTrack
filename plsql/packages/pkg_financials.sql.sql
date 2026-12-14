CREATE OR REPLACE PACKAGE pkg_financials AS
    PROCEDURE record_repayment(p_loan_id IN NUMBER, p_amount IN NUMBER);
    FUNCTION get_loan_balance(p_loan_id IN NUMBER) RETURN NUMBER;
END pkg_financials;
/


-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE PACKAGE BODY pkg_financials AS
    PROCEDURE record_repayment(p_loan_id IN NUMBER, p_amount IN NUMBER) AS
        v_new_id NUMBER;
    BEGIN
        SELECT NVL(MAX(repayment_id), 0) + 1 INTO v_new_id FROM REPAYMENTS;
        
        INSERT INTO REPAYMENTS (repayment_id, loan_id, amount_paid, payment_date)
        VALUES (v_new_id, p_loan_id, p_amount, SYSDATE);
        COMMIT;
    END record_repayment;

    FUNCTION get_loan_balance(p_loan_id IN NUMBER) RETURN NUMBER IS
        v_loan_amt NUMBER;
        v_paid_amt NUMBER;
    BEGIN
        SELECT loan_amount INTO v_loan_amt FROM LOANS WHERE loan_id = p_loan_id;
        SELECT NVL(SUM(amount_paid), 0) INTO v_paid_amt FROM REPAYMENTS WHERE loan_id = p_loan_id;
        RETURN v_loan_amt - v_paid_amt;
    END get_loan_balance;
END pkg_financials;
/
