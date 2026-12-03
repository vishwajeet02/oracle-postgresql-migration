-- ============================================================
-- PROJECT: Oracle to PostgreSQL Migration Capstone
-- MODULE : 04 - PostgreSQL Extensions
-- FILE   : 04_test_extensions.sql
-- ============================================================


-- 1. Test pgcrypto: Generate SHA-256 hash

SELECT encode(
    digest('PostgreSQL Migration', 'sha256'),
    'hex'
) AS sha256_hash;


-- 2. Test pgcrypto: Generate a random UUID

SELECT gen_random_uuid() AS generated_uuid;


-- 3. Test citext availability as a data type
-- (We are checking its type support, not installing it.)

SELECT
    typname,
    typnamespace::regnamespace AS type_schema
FROM pg_type
WHERE typname = 'citext';


-- 4. Test uuid-ossp availability through its extension metadata

SELECT
    name,
    default_version,
    installed_version
FROM pg_available_extensions
WHERE name = 'uuid-ossp';