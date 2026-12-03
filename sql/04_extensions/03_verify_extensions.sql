-- ============================================================
-- PROJECT: Oracle to PostgreSQL Migration Capstone
-- MODULE : 04 - PostgreSQL Extensions
-- FILE   : 03_verify_extensions.sql
-- ============================================================

SELECT
    e.extname,
    e.extversion,
    n.nspname AS schema_name
FROM pg_extension e
JOIN pg_namespace n
    ON n.oid = e.extnamespace
ORDER BY e.extname;