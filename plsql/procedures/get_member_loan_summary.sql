
-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE PROCEDURE get_member_loan_summary (
    p_member_id IN NUMBER,
    p_total_loans OUT NUMBER,
    p_total_savings OUT NUMBER
) AS
BEGIN
    SELECT COUNT(*) INTO p_total_loans FROM LOANS WHERE member_id = p_member_id;
    SELECT NVL(SUM(amount_saved),0) INTO p_total_savings FROM CONTRIBUTIONS WHERE member_id = p_member_id;
EXCEPTION
    WHEN OTHERS THEN
        p_total_loans := 0;
        p_total_savings := 0;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
