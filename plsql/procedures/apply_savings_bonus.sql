

-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE PROCEDURE apply_savings_bonus (
    p_amount IN OUT NUMBER,
    p_bonus_rate IN NUMBER DEFAULT 0.05
) AS
BEGIN
    IF p_amount <= 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'Amount must be positive.');
    END IF;
    p_amount := p_amount + (p_amount * p_bonus_rate);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
