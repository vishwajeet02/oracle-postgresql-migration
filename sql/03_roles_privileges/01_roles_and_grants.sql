-- ============================================================
-- PROJECT: Oracle to PostgreSQL Migration Capstone
-- MODULE : 03 - Roles, Privileges and Ownership
-- FILE   : 01_roles_and_grants.sql
-- ============================================================

-- 1. Create a group role (cannot log in)
CREATE ROLE hr_comp_app_role NOLOGIN;

-- 2. Create a service login role
CREATE ROLE hr_comp_svc
LOGIN
PASSWORD 'ChangeMe_LabPass_2026!';

-- 3. Allow access to the hr_comp schema
GRANT USAGE ON SCHEMA hr_comp
TO hr_comp_app_role;

-- 4. Grant table permissions
GRANT SELECT, INSERT, UPDATE
ON ALL TABLES IN SCHEMA hr_comp
TO hr_comp_app_role;

-- 5. Grant sequence permissions
GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA hr_comp
TO hr_comp_app_role;

-- 6. Grant function execution permissions
GRANT EXECUTE
ON ALL FUNCTIONS IN SCHEMA hr_comp
TO hr_comp_app_role;

-- 7. Grant permissions on future tables
ALTER DEFAULT PRIVILEGES IN SCHEMA hr_comp
GRANT SELECT, INSERT, UPDATE
ON TABLES TO hr_comp_app_role;

-- 8. Grant permissions on future sequences
ALTER DEFAULT PRIVILEGES IN SCHEMA hr_comp
GRANT USAGE, SELECT
ON SEQUENCES TO hr_comp_app_role;

-- 9. Assign the group role to the login role
GRANT hr_comp_app_role TO hr_comp_svc;

-- 10. Verify table privileges
SELECT
    grantee,
    privilege_type,
    table_schema,
    table_name
FROM information_schema.table_privileges
WHERE table_schema = 'hr_comp'
  AND grantee = 'hr_comp_app_role'
ORDER BY table_name, privilege_type;