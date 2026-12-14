-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

CREATE OR REPLACE FUNCTION is_weekday_or_holiday RETURN VARCHAR2 AS
    v_day VARCHAR2(10);
    v_is_holiday NUMBER;
BEGIN
    SELECT TO_CHAR(SYSDATE, 'D') INTO v_day FROM DUAL;
    SELECT COUNT(*) INTO v_is_holiday FROM HOLIDAYS WHERE holiday_date = TRUNC(SYSDATE);
    
    IF v_day BETWEEN '2' AND '6' THEN
        RETURN 'WEEKDAY';
    ELSIF v_is_holiday > 0 THEN
        RETURN 'HOLIDAY';
    ELSE
        RETURN 'WEEKEND';
    END IF;
END;
/
