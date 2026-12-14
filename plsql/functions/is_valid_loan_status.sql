
-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE FUNCTION is_valid_loan_status (p_status IN VARCHAR2) RETURN BOOLEAN AS
BEGIN
    RETURN p_status IN ('Fully Paid', 'Current', 'Charged Off');
END;
/
