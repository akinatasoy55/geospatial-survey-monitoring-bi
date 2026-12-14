-- ============================================================================
-- 01_extract_survey_progress.sql
-- Purpose: Extract district- and neighborhood-level field survey progress
-- Security: Production database, schema, and wave IDs are parameterized.
-- ============================================================================

SELECT
    survey_wave_id      AS report_id,
    region_name         AS region_name,
    region_code         AS region_code,
    sub_region_code     AS sub_region_code,
    province_code       AS province_code,
    province_name       AS province_name,
    district_code       AS district_code,
    district_name       AS district_name,
    neighborhood_code   AS neighborhood_code,
    neighborhood_name   AS neighborhood_name,
    total_units         AS total_units,
    completed_units     AS completed_units,
    partial_units       AS partial_units,
    non_existent_units  AS non_existent_units,
    non_response_units  AS non_response_units
FROM analytics_dw.fact_field_monitoring
WHERE survey_wave_id = :active_wave_id
  AND sub_region_code IS NOT NULL;
