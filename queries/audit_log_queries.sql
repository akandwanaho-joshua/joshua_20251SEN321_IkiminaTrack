-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

-- View all audit logs
SELECT * FROM AUDIT_LOG ORDER BY audit_id DESC;

-- Count denied vs allowed attempts
SELECT result, COUNT(*) AS total FROM AUDIT_LOG GROUP BY result;

-- View denied attempts only
SELECT * FROM AUDIT_LOG WHERE result = 'DENIED';
