
-- ============================================================
-- PROJECT: Oracle to PostgreSQL Migration Capstone
-- MODULE : 01 - Compatibility Assessment
-- FILE   : 01_migration_assessment.sql
-- ============================================================


-- STEP 1: Create migration assessment tracking table

CREATE TABLE mig_assessment (
    item_id       INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    oracle_object TEXT NOT NULL,

    object_type   TEXT NOT NULL CHECK (
        object_type IN (
            'TABLE',
            'SEQUENCE',
            'FUNCTION',
            'PROCEDURE',
            'TRIGGER',
            'QUERY'
        )
    ),

    risk_level    TEXT NOT NULL CHECK (
        risk_level IN ('LOW', 'MEDIUM', 'HIGH')
    ),

    pg_target_type TEXT NOT NULL,
    notes         TEXT NOT NULL
);


-- STEP 2: Insert sample Oracle objects and their migration assessment

INSERT INTO mig_assessment (
    oracle_object,
    object_type,
    risk_level,
    pg_target_type,
    notes
)
VALUES
(
    'EMPLOYEES_SEQ',
    'SEQUENCE',
    'LOW',
    'IDENTITY / SEQUENCE',
    'Replace .NEXTVAL with nextval() or GENERATED AS IDENTITY'
),
(
    'EMPLOYEES',
    'TABLE',
    'MEDIUM',
    'TABLE (NUMERIC, TIMESTAMPTZ)',
    'Map NUMBER(p,s) to NUMERIC(p,s), DATE to TIMESTAMP(0)/TIMESTAMPTZ'
),
(
    'GET_NET_COMP',
    'FUNCTION',
    'LOW',
    'FUNCTION (STABLE)',
    'Replace NVL with COALESCE and verify ROUND behavior'
),
(
    'APPLY_MERIT_RAISE',
    'PROCEDURE',
    'HIGH',
    'PROCEDURE',
    'Verify transaction boundaries and RAISE EXCEPTION SQLSTATE codes'
),
(
    'TRG_EMP_AUDIT',
    'TRIGGER',
    'MEDIUM',
    'TRIGGER + TRIGGER FUNCTION',
    'Split into trigger function returning trigger and CREATE TRIGGER'
),
(
    'QRY_ORG_HIERARCHY',
    'QUERY',
    'HIGH',
    'WITH RECURSIVE CTE',
    'Convert CONNECT BY PRIOR / LEVEL into recursive CTE'
);


-- STEP 3: View all migration assessment records

SELECT *
FROM mig_assessment
ORDER BY item_id;


-- STEP 4: Count objects according to migration risk

SELECT
    risk_level,
    COUNT(*) AS object_count
FROM mig_assessment
GROUP BY risk_level
ORDER BY risk_level;


-- STEP 5: Identify high-risk migration objects

SELECT
    oracle_object,
    object_type,
    risk_level,
    pg_target_type,
    notes
FROM mig_assessment
WHERE risk_level = 'HIGH'
ORDER BY oracle_object;
