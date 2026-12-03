
-- ============================================================
-- PROJECT: Oracle to PostgreSQL Migration Capstone
-- MODULE : 02 - Schema and PL/pgSQL Migration
-- FILE   : 02_compensation_function.sql
-- ============================================================


-- STEP 1: Create compensation calculation function

CREATE OR REPLACE FUNCTION hr_comp.get_total_comp(
    p_base_salary NUMERIC,
    p_bonus_pct NUMERIC
)
RETURNS NUMERIC
LANGUAGE plpgsql
IMMUTABLE
AS $$
BEGIN

    RETURN ROUND(
        COALESCE(p_base_salary, 0) *
        (1 + COALESCE(p_bonus_pct, 0) / 100.0),
        2
    );

END;
$$;


-- STEP 2: Test normal compensation calculation

SELECT hr_comp.get_total_comp(100000, 15);

-- Expected: 115000.00


-- STEP 3: Test NULL bonus percentage

SELECT hr_comp.get_total_comp(100000, NULL);

-- Expected: 100000.00


-- STEP 4: Test NULL base salary

SELECT hr_comp.get_total_comp(NULL, 15);

-- Expected: 0.00


-- STEP 5: Test decimal calculation

SELECT hr_comp.get_total_comp(85000.50, 12.5);

-- Expected: 95625.56

