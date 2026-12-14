-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

CREATE OR REPLACE TRIGGER trg_block_weekday_loans
BEFORE INSERT OR UPDATE OR DELETE ON LOANS
FOR EACH ROW
DECLARE
    v_status VARCHAR2(20);
BEGIN
    v_status := is_weekday_or_holiday();
    IF v_status IN ('WEEKDAY', 'HOLIDAY') THEN
        INSERT INTO AUDIT_LOG (audit_user, table_name, operation, result)
        VALUES (USER, 'LOANS', 'INSERT/UPDATE/DELETE', 'DENIED');
        RAISE_APPLICATION_ERROR(-20050, 'Access Denied: Cannot modify LOANS on a weekday or holiday.');
    ELSE
        INSERT INTO AUDIT_LOG (audit_user, table_name, operation, result)
        VALUES (USER, 'LOANS', 'INSERT/UPDATE/DELETE', 'ALLOWED');
    END IF;
END;
/
