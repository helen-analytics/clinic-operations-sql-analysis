# Clinic Operations SQL Analysis

**Author: Helen Gamble | B.S. Health Informatics student, University of Central Florida**

I built this database for my healthcare databases course to explore questions a clinic operations analyst might need to answer: How long are patients waiting? How often do appointments become no-shows? Which providers have the most completed visits? Which patients may need follow-up?

The project uses SQLite and DB Browser for SQLite. All patient and provider records are fictional, and patient email addresses use `example.com`. This is an academic project, not an analysis of an actual clinic.

## Project files

| File | Purpose |
| --- | --- |
| [01_build_database.sql](sql/01_build_database.sql) | Creates the four tables and inserts all mock records |
| [02_analysis_queries.sql](sql/02_analysis_queries.sql) | Answers the four business questions, plus an optional check for patients with no completed visits |
| [03_validation.sql](sql/03_validation.sql) | Checks row counts, foreign keys, integrity, visit coverage, and time order |
| [results](results/) | CSV outputs generated from the included database script |
| [AI_DISCLOSURE.md](AI_DISCLOSURE.md) | Describes AI assistance and the source version |

## Database design

| Table | Primary key | Relationships and purpose | Rows |
| --- | --- | --- | ---: |
| patients | patient_id | Fictional patient demographics and contact information | 100 |
| providers | provider_id | Provider names and specialties | 12 |
| appointments | appointment_id | patient_id references patients; provider_id references providers | 220 |
| visit_metrics | appointment_id | References appointments; stores check-in, provider-seen, and check-out timestamps | 181 |
| **Total** | | | **513** |

```mermaid
erDiagram
    patients ||--o{ appointments : schedules
    providers ||--o{ appointments : sees
    appointments ||--o| visit_metrics : records
```

A patient or provider can have many appointments. An appointment can have at most one timing record because `visit_metrics.appointment_id` is both a primary key and a foreign key. In this dataset, only Completed appointments have timing records. This status rule is checked by the validation queries; it is not enforced by a trigger.

Specialty is stored in providers rather than repeated in appointments. Wait time is calculated during analysis instead of stored. Constraints restrict appointment statuses and the mock gender categories, require key fields, and keep visit timestamps in order.

## How to run

1. Download this repository using **Code → Download ZIP**, then extract it.
2. In DB Browser for SQLite, select **New Database**, save a new `.db` file, and cancel the initial table-creation dialog.
3. In **Execute SQL**, run `PRAGMA foreign_keys = ON;` before running the build script.
4. Open `sql/01_build_database.sql` and execute the entire script. It includes a transaction and `COMMIT`.
5. Open `sql/03_validation.sql` and run the statements individually. The foreign key check and exception queries should return no rows; the integrity check should return `ok`.
6. Open `sql/02_analysis_queries.sql`. Highlight and run each complete statement separately to view its output.

**Use a separate project database:** the build script drops and recreates the four named tables if they already exist. It was verified both on an empty database and on a second run with foreign key enforcement enabled.

## Questions and findings

The reporting date is **November 22, 2026**. Appointment data spans March 2025 through October 2026. The SQL uses an exclusive upper bound of November 23 to include the full reporting day.

### 1. Average patient wait time

The query joins visit_metrics, appointments, and providers. It subtracts check-in from provider-seen time using `julianday`, converts days to minutes, and averages the results overall and by specialty.

| Specialty | Completed visits with metrics | Average wait, minutes |
| --- | ---: | ---: |
| Overall | 181 | 18.30 |
| Cardiology | 36 | 25.17 |
| Dermatology | 54 | 14.00 |
| Family Medicine | 57 | 16.00 |
| Orthopedics | 34 | 21.71 |

Cardiology has the longest average wait in this mock dataset. A clinic could review appointment timing and patient flow before deciding whether staffing or scheduling changes are needed. The result does not establish the cause of the difference.

### 2. No-show rate overall and by month

The rate is **No-Show / (Completed + No-Show) × 100**, excluding cancellations. There are **21 no-shows out of 202 eligible appointments: 10.40%**. Monthly counts use `strftime`, `GROUP BY`, and conditional aggregation. Small monthly counts and patterned mock data limit interpretation of trends.

### 3. Providers with the most completed visits in the last completed quarter

The reporting quarter is **July 1–September 30, 2026**. Seven providers tie for the highest count at **three completed appointments each**. The query returns all providers with completed visits, ordered by count, without discarding ties. It measures visit volume, not distinct patients, utilization, available hours, or productivity.

### 4. Patients who may need follow-up

The query finds each returning patient's latest completed visit with `MAX`, then uses `HAVING` to identify dates strictly before **November 22, 2025**. It returns **19 patients**. An optional companion query returns **zero patients with no completed visits**.

This is a list for record review, not proof that patients are clinically overdue or have left the practice. Follow-up needs, care elsewhere, and contact preferences would need review before outreach.

## Validation and limitations

- The script rebuilds successfully with foreign keys enabled: 100 patients, 12 providers, 220 appointments, and 181 visit records.
- `PRAGMA foreign_key_check` returns no violations, and `PRAGMA integrity_check` returns `ok`.
- Every Completed appointment has metrics; no other status has metrics. Visit timestamps are in order.
- This repository uses the original uploaded `GambleH_Group1.sql` dataset. A revised dataset was used later for the presentation; its results are not mixed into this repository.
- The original data has exactly 11 appointments per month, patterned no-shows, and weekend appointments. These are generation artifacts, not evidence about real clinic operations.
- SQLite does not enforce VARCHAR length limits or validate dates solely from DATE/DATETIME declarations. The current schema also does not restrict specialty values or enforce date formats.
- The gender field uses two categories specified for this class exercise; it is not intended as a production demographic model.
- Useful future work includes more varied synthetic data, provider availability, appointment duration, and documenting reasons for cancellations and missed visits.

## Skills demonstrated

Relational database design, primary and foreign keys, constraints, SQLite, joins, CTEs, subqueries, conditional aggregation, date functions, `GROUP BY`, `HAVING`, data validation, and communicating findings with appropriate limitations.
