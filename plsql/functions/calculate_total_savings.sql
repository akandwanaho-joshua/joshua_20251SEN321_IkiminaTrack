
-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE FUNCTION calculate_total_savings (
    p_member_id IN NUMBER
) RETURN NUMBER IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(amount_saved), 0) INTO v_total
    FROM CONTRIBUTIONS
    WHERE member_id = p_member_id;
    
    RETURN v_total;
END;
/
