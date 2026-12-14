
-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina
CREATE OR REPLACE TRIGGER trg_prevent_default_loan
BEFORE INSERT ON LOANS
FOR EACH ROW
DECLARE
    v_default_count NUMBER;
BEGIN
    -- Check if the member has any 'Charged Off' (defaulted) loans
    SELECT COUNT(*) INTO v_default_count
    FROM LOANS
    WHERE member_id = :NEW.member_id 
    AND loan_status = 'Charged Off';
    
    IF v_default_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Access Denied: Member has defaulted loans and cannot take a new one.');
    END IF;
END;
/
