-- Read-only checks. Foreign key enforcement must also be enabled before builds.
PRAGMA foreign_key_check;
PRAGMA integrity_check;

SELECT 'patients' AS table_name, COUNT(*) AS row_count FROM patients
UNION ALL SELECT 'providers', COUNT(*) FROM providers
UNION ALL SELECT 'appointments', COUNT(*) FROM appointments
UNION ALL SELECT 'visit_metrics', COUNT(*) FROM visit_metrics;

-- These three queries should return no rows.
SELECT v.appointment_id AS metrics_for_noncompleted_appointment
FROM visit_metrics AS v
JOIN appointments AS a ON a.appointment_id = v.appointment_id
WHERE a.status <> 'Completed';

SELECT a.appointment_id AS completed_appointment_missing_metrics
FROM appointments AS a
LEFT JOIN visit_metrics AS v ON a.appointment_id = v.appointment_id
WHERE a.status = 'Completed' AND v.appointment_id IS NULL;

SELECT appointment_id AS invalid_visit_timing
FROM visit_metrics
WHERE check_in_time > seen_by_provider_time
   OR seen_by_provider_time > check_out_time;
