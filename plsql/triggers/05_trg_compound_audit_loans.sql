-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

CREATE OR REPLACE TRIGGER trg_compound_audit_loans
FOR INSERT OR UPDATE OR DELETE ON LOANS
COMPOUND TRIGGER

    AFTER STATEMENT IS
    BEGIN
        INSERT INTO AUDIT_LOG (audit_user, table_name, operation, result)
        VALUES (USER, 'LOANS', 'COMPOUND ACTION', 'ALLOWED');
    END AFTER STATEMENT;

END trg_compound_audit_loans;
/
