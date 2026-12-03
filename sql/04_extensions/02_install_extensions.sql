-- ============================================================
-- PROJECT: Oracle to PostgreSQL Migration Capstone
-- MODULE : 04 - PostgreSQL Extensions
-- FILE   : 02_install_extensions.sql
-- ============================================================

-- Install B-tree support for GIN indexes
CREATE EXTENSION IF NOT EXISTS btree_gin;

-- Install cryptographic functions
CREATE EXTENSION IF NOT EXISTS pgcrypto;