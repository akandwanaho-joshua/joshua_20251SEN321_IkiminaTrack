
-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE PROCEDURE transaction_with_savepoint (
    p_member_id IN NUMBER,
    p_amount1 IN NUMBER,
    p_amount2 IN NUMBER
) AS
BEGIN
    SAVEPOINT sp_before_contrib;
    
    INSERT INTO CONTRIBUTIONS (contribution_id, member_id, amount_saved, contribution_date)
    VALUES ((SELECT NVL(MAX(contribution_id),0)+1 FROM CONTRIBUTIONS), p_member_id, p_amount1, SYSDATE);
    
    SAVEPOINT sp_after_first;
    
    -- This might fail (e.g., negative amount triggers check constraint)
    INSERT INTO CONTRIBUTIONS (contribution_id, member_id, amount_saved, contribution_date)
    VALUES ((SELECT NVL(MAX(contribution_id),0)+1 FROM CONTRIBUTIONS), p_member_id, p_amount2, SYSDATE);
    
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_after_first;
        DBMS_OUTPUT.PUT_LINE('Second insert failed. First insert kept. Error: ' || SQLERRM);
        COMMIT;
END;
/
