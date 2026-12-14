-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

CREATE TABLE HOLIDAYS (
    holiday_date DATE PRIMARY KEY,
    holiday_name VARCHAR2(100) NOT NULL
);

INSERT INTO HOLIDAYS VALUES (DATE '2026-01-01', 'New Year');
INSERT INTO HOLIDAYS VALUES (DATE '2026-02-01', 'Heroes Day');
INSERT INTO HOLIDAYS VALUES (DATE '2026-04-07', 'Genocide Memorial Day');
INSERT INTO HOLIDAYS VALUES (DATE '2026-07-01', 'Independence Day');
INSERT INTO HOLIDAYS VALUES (DATE '2026-07-04', 'Liberation Day');
INSERT INTO HOLIDAYS VALUES (DATE '2026-12-25', 'Christmas');
COMMIT;
