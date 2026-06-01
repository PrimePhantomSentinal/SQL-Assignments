-- EXERCISE 3 — Assign Permissions and Roles

CREATE USER 'analyst_user'@'%' IDENTIFIED BY 'StrongPassword123';
CREATE ROLE IF NOT EXISTS data_analyst;
GRANT SELECT ON accommodation.* TO data_analyst;
GRANT data_analyst TO 'analyst_user'@'%';
SET DEFAULT ROLE data_analyst TO 'analyst_user'@'%';
REVOKE DELETE ON accommodation.* FROM 'analyst_user'@'%';
