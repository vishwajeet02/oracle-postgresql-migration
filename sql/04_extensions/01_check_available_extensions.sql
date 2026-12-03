-- ============================================================
-- PROJECT: Oracle to PostgreSQL Migration Capstone
-- MODULE : 04 - PostgreSQL Extensions
-- FILE   : 01_check_available_extensions.sql
-- ============================================================

-- Check available and installed extensions

SELECT
    name,
    default_version,
    installed_version,
    LEFT(comment, 70) AS summary
FROM pg_available_extensions
WHERE name IN (
    'pg_stat_statements',
    'btree_gin',
    'pgcrypto',
    'uuid-ossp',
    'citext'
)
ORDER BY name;