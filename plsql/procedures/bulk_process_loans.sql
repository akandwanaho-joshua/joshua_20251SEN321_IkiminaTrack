
-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE PROCEDURE bulk_process_loans AS
    CURSOR c_loans IS
        SELECT loan_id, loan_amount, loan_status FROM LOANS WHERE loan_status = 'Current';
    TYPE t_loan_rec IS TABLE OF c_loans%ROWTYPE;
    v_records t_loan_rec;
BEGIN
    OPEN c_loans;
    FETCH c_loans BULK COLLECT INTO v_records;
    CLOSE c_loans;
    DBMS_OUTPUT.PUT_LINE('Total active loans processed: ' || v_records.COUNT);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
