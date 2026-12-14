
-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE PROCEDURE record_contribution (
    p_member_id IN NUMBER,
    p_amount IN NUMBER
) AS
    v_new_id NUMBER;
BEGIN
    -- Generate a new ID by finding the max ID and adding 1
    SELECT NVL(MAX(contribution_id), 0) + 1 INTO v_new_id FROM CONTRIBUTIONS;

    -- Insert the new contribution
    INSERT INTO CONTRIBUTIONS (contribution_id, member_id, amount_saved, contribution_date)
    VALUES (v_new_id, p_member_id, p_amount, SYSDATE);
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Contribution recorded successfully.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
