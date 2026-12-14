-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

CREATE TABLE AUDIT_LOG (
    audit_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    audit_user VARCHAR2(100),
    audit_date TIMESTAMP DEFAULT SYSTIMESTAMP,
    table_name VARCHAR2(50),
    operation VARCHAR2(20),
    result VARCHAR2(10)
);
