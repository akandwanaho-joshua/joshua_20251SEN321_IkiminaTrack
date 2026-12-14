
-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE PROCEDURE approve_loan (
    p_loan_id IN NUMBER,
    p_new_status IN VARCHAR2
) AS
BEGIN
    UPDATE LOANS SET loan_status = p_new_status WHERE loan_id = p_loan_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'Loan ID not found.');
    END IF;
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
