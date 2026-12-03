
-- ============================================================
-- PROJECT: Oracle to PostgreSQL Migration Capstone
-- MODULE : 02 - Schema and PL/pgSQL Migration
-- FILE   : 01_create_schema_tables.sql
-- ============================================================


-- STEP 1: Create application schema

CREATE SCHEMA hr_comp;


-- STEP 2: Create employees table

CREATE TABLE hr_comp.employees (

    emp_id       INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    emp_code     TEXT NOT NULL UNIQUE,

    full_name    TEXT NOT NULL,

    base_salary  NUMERIC(12, 2) NOT NULL
                 CHECK (base_salary >= 0),

    bonus_pct    NUMERIC(5, 2) DEFAULT 0,

    hired_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    dept_code    TEXT NOT NULL

);


-- STEP 3: Create compensation audit table

CREATE TABLE hr_comp.comp_audit (

    audit_id     BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    emp_id       INT NOT NULL,

    old_salary   NUMERIC(12, 2),

    new_salary   NUMERIC(12, 2),

    changed_at   TIMESTAMPTZ NOT NULL DEFAULT NOW()

);


-- STEP 4: Verify created tables

SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'hr_comp'
ORDER BY table_name;


-- STEP 5: Inspect employee table columns

SELECT
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'hr_comp'
  AND table_name = 'employees'
ORDER BY ordinal_position;


SELECT * FROM hr_comp.employees;

SELECT * FROM hr_comp.comp_audit;