
-- ============================================================
-- PROJECT: Oracle to PostgreSQL Migration Capstone
-- MODULE : 02 - Schema and PL/pgSQL Migration
-- FILE   : 03_salary_audit_trigger.sql
-- ============================================================

-- 1. Create the trigger function

CREATE OR REPLACE FUNCTION hr_comp.trg_employees_salary_audit()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.base_salary IS DISTINCT FROM OLD.base_salary THEN

        INSERT INTO hr_comp.comp_audit (
            emp_id,
            old_salary,
            new_salary
        )
        VALUES (
            NEW.emp_id,
            OLD.base_salary,
            NEW.base_salary
        );

    END IF;

    RETURN NEW;
END;
$$;


-- 2. Create the trigger

CREATE TRIGGER au_employees_salary
AFTER UPDATE OF base_salary
ON hr_comp.employees
FOR EACH ROW
EXECUTE FUNCTION hr_comp.trg_employees_salary_audit();


-- 3. Verify trigger installation

SELECT
    trigger_name,
    event_manipulation,
    event_object_table,
    action_timing
FROM information_schema.triggers
WHERE trigger_schema = 'hr_comp'
ORDER BY trigger_name;


