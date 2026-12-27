-- Complaints and SLA
-- Database: meridian_clean
use meridian_clean;

-- Business question(s):
--   What is SLA compliance, resolution time and escalation by category and team?

-- Definitions (write them before the query):
--   numerator:   complaints in the base with sla_breached_flag = 'N' (met the SLA)
--   denominator: complaints with a resolution_date (1,932) PLUS open complaints already flagged
--                sla_breached_flag = 'Y' (16) = 1,948. Open complaints still inside the deadline (52) are left out.
--   filters / time window: none by date. Whole complaints table (2,000 rows), one snapshot.
--   assumption:  the flag is used as given (date-based, matches the bank's system). 89 complaints are
--                under 9 hours over the hour limit but on time by date. Not counted as breaches.
-- Validation: all 9 queries run in MySQL (meridian_clean). Outputs match the results noted below each query.
-- Control checks:
--   2,000 complaints in total
--   resolved = resolution_date present

-- Useful practice questions: S9.1, S9.2, S9.3, S6.1, S12.5


-- QUERY:

-- Control check 1 (status vs resolution_date):
select complaint_status, count(*) as total_complaints, count(resolution_date) as resolved_complaints,
sum(resolution_date is null) as not_resolved
from complaints
group by complaint_status;
-- Result: Closed 1348/1348/0, Reopened 43/43/0, Resolved 463/463/0, Rejected 78/78/0,
--         Open 17/0/17, In Progress 51/0/51.
-- Total 2,000. Resolved (has resolution_date) = 1,932. Not resolved = 68.
-- Status and resolution_date agree in every group.

-- Control check 2 (sla_breached_flag vs hours, resolved complaints only):
select
  sum(case when sla_breached_flag = 'Y' and resolution_time_hours <= sla_days * 24 then 1 else 0 end) as flag_Y_but_on_time,
  sum(case when sla_breached_flag = 'N' and resolution_time_hours > sla_days * 24 then 1 else 0 end) as flag_N_but_late
from complaints
where resolution_date is not null;
-- Result: flag_Y_but_on_time = 0, flag_N_but_late = 89.
-- Flag never over-reports, but misses 89 late complaints. Reason: to be checked.

-- Control check 3 (why 89 mismatches?):
select count(*) as n, min(resolution_time_hours - sla_days*24) as min_over,
       max(resolution_time_hours - sla_days*24) as max_over,
       sum(datediff(resolution_date, complaint_date) <= sla_days) as within_sla_by_dates
from complaints
where resolution_date is not null
  and sla_breached_flag = 'N'
  and resolution_time_hours > sla_days * 24;
-- Result: n = 89, min_over = 0.2 h, max_over = 8.9 h, within_sla_by_dates = 89.
-- All 89 are less than 1 day over the hours limit and on time by calendar dates.
-- Conclusion: sla_breached_flag compares DATES (resolution_date - complaint_date <= sla_days), not hours.

-- Control check 4 (flag on unresolved complaints):
select sla_breached_flag, count(*)
from complaints
where resolution_date is null
group by sla_breached_flag;
-- Result: N = 52, Y = 16 (total 68 = Open 17 + In Progress 51).
-- Every unresolved complaint has a flag. 16 open complaints are already past their deadline (breached).

-- ===== PART B: SLA compliance =====
-- Query 1: overall
select count(*) as base,
       sum(sla_breached_flag = 'Y') as breached,
       sum(sla_breached_flag = 'N') as met,
       round(100 * sum(sla_breached_flag = 'N') / count(*), 2) as compliance_pct
from complaints
where resolution_date is not null or sla_breached_flag = 'Y';
-- Result: base 1948 | breached 287 | met 1661 | compliance 85.27%
-- (breached = 271 resolved + 16 open)

-- Query 2: by category, lowest first
select complaint_category,
       count(*) as base,
       sum(sla_breached_flag = 'Y') as breached,
       sum(sla_breached_flag = 'N') as met,
       round(100 * sum(sla_breached_flag = 'N') / count(*), 2) as compliance_pct
from complaints
where resolution_date is not null or sla_breached_flag = 'Y'
group by complaint_category
order by compliance_pct;
-- Result (run in MySQL): complaint_category | base | breached | met | compliance_pct
-- ATM Issue          180  33  147  81.67
-- Service Request    248  45  203  81.85
-- Loan Issue         151  25  126  83.44
-- Mobile Banking     140  21  119  85.00
-- UPI Failure        328  47  281  85.67
-- Transaction Issue  304  43  261  85.86
-- Account Issue      194  25  169  87.11
-- Card Issue         197  25  172  87.31
-- Internet Banking    74   9   65  87.84
-- Branch Service      82   9   73  89.02
-- KYC                 37   4   33  89.19
-- Fraud               13   1   12  92.31
-- Totals: base 1,948 | breached 287 | met 1,661. Matches Query 1. Fraud has only 13 complaints.
-- Query 3: by assigned team
select assigned_team,
       count(*) as base,
       sum(sla_breached_flag = 'Y') as breached,
       round(100 * sum(sla_breached_flag = 'N') / count(*), 2) as compliance_pct
from complaints
where resolution_date is not null or sla_breached_flag = 'Y'
group by assigned_team
order by compliance_pct;
-- Result: ATM & Cash Management 81.67 | Retail Lending Operations 83.44 | Branch Operations 84.92 (524)
-- Digital Payments Support 85.67 | Payments Operations 85.86 | Digital Banking Support 85.98
-- Cards Servicing 87.31 | KYC Operations 89.19 | Fraud Risk Management 92.31 (13)

-- ===== PART C: resolution time and escalation =====
-- Query 4: resolution time by category (resolved complaints only)
-- Note: sla_days is not one value per category. Standard SLA by category (5, 7, 10 or 14 days),
-- Critical priority = 3 days, Banking Ombudsman / RBI cases = 30 days. So sla_days is not grouped here.
select complaint_category,
       count(*) as resolved,
       round(avg(resolution_time_hours), 1) as avg_hours,
       round(avg(resolution_time_hours) / 24, 2) as avg_days
from complaints
where resolution_date is not null
group by complaint_category
order by avg_days desc;
-- Result (avg days, standard SLA): Loan Issue 9.18 (14) | Branch Service 6.94 (10) | Account Issue 6.53 (10)
-- Mobile Banking 5.92 (7) | Transaction Issue 5.85 (7) | Card Issue 5.61 (7) | Service Request 5.47 (5)
-- Internet Banking 4.86 (7) | ATM Issue 4.73 (5) | UPI Failure 4.37 (5) | KYC 3.92 (7) | Fraud 3.39 (10)
-- Service Request is the only category whose average is above its standard SLA (5.47 vs 5 days).
-- Query 5: escalation by category (all 2,000 complaints)
select complaint_category,
       count(*) as complaints,
       sum(escalation_flag = 'Y') as escalated,
       round(100 * sum(escalation_flag = 'Y') / count(*), 2) as escalated_pct
from complaints
group by complaint_category
order by escalated_pct desc;
-- Result: Service Request 63/252 = 25.00% | Loan Issue 20.96 | Transaction Issue 19.93 | Branch Service 19.28
-- Card Issue 18.93 | Account Issue 18.05 | Mobile Banking 17.73 | UPI Failure 17.52 | ATM Issue 16.57
-- KYC 16.22 | Fraud 15.38 | Internet Banking 7.69 (6 of 78). Overall 378 of 2,000 = 18.90%.

-- Query 6: where escalated complaints end up
select escalation_level, count(*) as complaints
from complaints
where escalation_flag = 'Y'
group by escalation_level
order by complaints desc;
-- Result: L2 - Branch Head 195 | L3 - Regional Head 77 | Banking Ombudsman / RBI 56 | Nodal Officer 50 (total 378)
-- 56 complaints (2.80% of all) reached the Banking Ombudsman / RBI.

-- ===== PART D: customer satisfaction score (1 to 5) =====
-- Query 7: overall (rated complaints only)
select count(customer_satisfaction_score) as rated,
       round(avg(customer_satisfaction_score), 2) as avg_score,
       round(100 * sum(customer_satisfaction_score >= 4) / count(customer_satisfaction_score), 2) as csat_pct_4_or_5
from complaints;
-- Result: rated 855 of 1,932 resolved (44%) | avg 3.61 | 4 or 5 = 59.30%
-- Scores: 1=40, 2=126, 3=182, 4=284, 5=223

-- Query 8: satisfaction when SLA met vs breached (rated only)
select sla_breached_flag,
       count(customer_satisfaction_score) as rated,
       round(avg(customer_satisfaction_score), 2) as avg_score,
       round(100 * sum(customer_satisfaction_score >= 4) / count(customer_satisfaction_score), 2) as csat_pct_4_or_5
from complaints
where customer_satisfaction_score is not null
group by sla_breached_flag;
-- Result: N (met)      725 rated | avg 3.90 | 69.93% gave 4 or 5
--         Y (breached) 130 rated | avg 2.03 |  0.00% gave 4 or 5
-- Late complaints get far lower scores. Only resolved complaints are rated; 56% of them were not rated.
-- Query 9: SLA compliance by priority (same base as Query 1)
select priority,
       count(*) as base,
       sum(sla_breached_flag = 'Y') as breached,
       round(100 * sum(sla_breached_flag = 'N') / count(*), 2) as compliance_pct
from complaints
where resolution_date is not null or sla_breached_flag = 'Y'
group by priority
order by compliance_pct;
-- Result: Critical 103 / 25 breached / 75.73% | High 383 / 61 / 84.07 | Low 594 / 85 / 85.69 | Medium 868 / 116 / 86.64
-- Critical complaints (3-day SLA) are the weakest group.
-- SLA rule check from the data: all 56 sla_days = 30 rows are Banking Ombudsman / RBI cases (30 days).