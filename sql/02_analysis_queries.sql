-- Clinic Operations Analysis | SQLite
-- Reporting date: November 22, 2026. All records are fictional.
-- Run each statement separately to view its results in DB Browser for SQLite.

-- Q1: Average check-in-to-provider wait time overall and by specialty.
WITH wait_times AS (
    SELECT p.specialty,
           (julianday(v.seen_by_provider_time)
            - julianday(v.check_in_time)) * 1440 AS wait_minutes
    FROM visit_metrics AS v
    JOIN appointments AS a ON v.appointment_id = a.appointment_id
    JOIN providers AS p ON a.provider_id = p.provider_id
    WHERE a.status = 'Completed'
      AND a.appointment_date < '2026-11-23'
)
SELECT 'Overall' AS specialty, COUNT(*) AS completed_visits,
       ROUND(AVG(wait_minutes), 2) AS average_wait_minutes
FROM wait_times
UNION ALL
SELECT specialty, COUNT(*), ROUND(AVG(wait_minutes), 2)
FROM wait_times
GROUP BY specialty;

-- Q2: No-show rate overall and by month.
-- Denominator = Completed + No-Show; Canceled appointments are excluded.
WITH monthly_counts AS (
    SELECT strftime('%Y-%m', appointment_date) AS appointment_month,
           COUNT(*) AS eligible_appointments,
           SUM(CASE WHEN status = 'No-Show' THEN 1 ELSE 0 END) AS no_shows
    FROM appointments
    WHERE status IN ('Completed', 'No-Show')
      AND appointment_date < '2026-11-23'
    GROUP BY strftime('%Y-%m', appointment_date)
)
SELECT 'Overall' AS appointment_month,
       SUM(eligible_appointments) AS eligible_appointments,
       SUM(no_shows) AS no_shows,
       ROUND(100.0 * SUM(no_shows)
             / NULLIF(SUM(eligible_appointments), 0), 2) AS no_show_rate_percent
FROM monthly_counts
UNION ALL
SELECT appointment_month, eligible_appointments, no_shows,
       ROUND(100.0 * no_shows / NULLIF(eligible_appointments, 0), 2)
FROM monthly_counts
ORDER BY appointment_month;

-- Q3: Provider workload in the last completed calendar quarter.
-- July 1 through September 30, 2026; counts visits, not distinct patients.
-- All providers with completed visits are returned, preserving ties.
SELECT p.provider_id,
       p.first_name || ' ' || p.last_name AS provider_name,
       p.specialty, COUNT(*) AS completed_appointments
FROM providers AS p
JOIN appointments AS a ON p.provider_id = a.provider_id
WHERE a.status = 'Completed'
  AND a.appointment_date >= '2026-07-01'
  AND a.appointment_date < '2026-10-01'
GROUP BY p.provider_id, p.first_name, p.last_name, p.specialty
ORDER BY completed_appointments DESC, p.provider_id;

-- Q4: Previously seen patients whose last completed visit was over a year ago.
-- Strictly before November 22, 2025; these are candidates for record review,
-- not proof that a clinical follow-up is overdue.
SELECT p.patient_id, p.first_name, p.last_name, p.email,
       MAX(date(a.appointment_date)) AS last_completed_date
FROM patients AS p
JOIN appointments AS a ON p.patient_id = a.patient_id
WHERE a.status = 'Completed'
  AND a.appointment_date < '2026-11-23'
GROUP BY p.patient_id, p.first_name, p.last_name, p.email
HAVING MAX(date(a.appointment_date)) < '2025-11-22'
ORDER BY last_completed_date, p.patient_id;

-- Optional companion: Patients with no completed visit as of the reporting date.
SELECT p.patient_id, p.first_name, p.last_name, p.email
FROM patients AS p
WHERE NOT EXISTS (
    SELECT 1 FROM appointments AS a
    WHERE a.patient_id = p.patient_id
      AND a.status = 'Completed'
      AND a.appointment_date < '2026-11-23'
)
ORDER BY p.patient_id;
