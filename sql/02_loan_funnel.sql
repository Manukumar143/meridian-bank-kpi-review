-- Loan funnel and approval rate
-- Database: meridian_clean
use meridian_clean;

-- Business question(s):
--   How many applications are approved and disbursed, per loan type?
--   Where do applications drop out, and why are Home Loans rejected most?
--   Does the approval rate differ by sourcing channel?

-- Definitions :
--   applications: every row in loans (3,000)
--   approved:     approval_date is present
--   disbursed:    disbursement_date is present
--   decided:      approved + Rejected
--   numerator:    approved (approval rate), disbursed (disbursal rates)
--   denominator:  decided (approval rate), approved or all applications (disbursal rates)
--   filters / time window: none 
--   assumption:   Withdrawn and Under Review have no decision yet, so they are left
--                 out of the approval-rate base. Sanctioned loans are approved but
--                 not yet disbursed.

-- Control checks (all passed):
--   loan_status counts add up to 3,000
--   overall: 3,000 applications / 2,131 approved / 2,108 disbursed / 2,887 decided
--   per loan type: each count column adds up to the same four totals
--   per sourcing channel: each count column adds up to the same four totals
--   Home Loan rejection reasons add up to 175 (288 decided - 113 approved)

-- QUERY 1: check how loan_status maps to approval and disbursement dates
select loan_status,
       count(*)                 as loans,
       count(approval_date)     as with_approval_date,
       count(disbursement_date) as with_disbursement_date,
       count(approval_date) + count(case when loan_status = 'Rejected' then loan_id end) as decided_application
from loans
group by loan_status
order by loans desc;


-- QUERY 2: overall funnel in one row
-- Result: 3000 | 2131 | 2108 | 2887 | 98.92 | 70.27 | 73.81
with funnel as (
select count(*)                 as applications,
       count(approval_date)     as approved_application,
       count(disbursement_date) as disbursed_loans,
       count(approval_date) + count(case when loan_status = 'Rejected' then loan_id end) as decided_applications
from loans)
select applications, approved_application, disbursed_loans, decided_applications,
       round(100 * disbursed_loans / approved_application, 2)        as approved_to_disbursed_pct,
       round(100 * disbursed_loans / applications, 2)                as application_to_disbursed_pct,
       round(100 * approved_application / decided_applications, 2)   as approval_rate_decided_pct
from funnel;


-- QUERY 3: funnel by loan type (lowest approval rate first)
-- Finding: Home Loan has the lowest approval rate (39.24%), Gold Loan the highest (94.14%)
with funnel as (
select loan_type,
       count(*)                 as applications,
       count(approval_date)     as approved_application,
       count(disbursement_date) as disbursed_loans,
       count(approval_date) + count(case when loan_status = 'Rejected' then loan_id end) as decided_applications
from loans
group by loan_type)
select loan_type, applications, approved_application, disbursed_loans, decided_applications,
       round(100 * disbursed_loans / approved_application, 2)        as approved_to_disbursed_pct,
       round(100 * disbursed_loans / applications, 2)                as application_to_disbursed_pct,
       round(100 * approved_application / decided_applications, 2)   as approval_rate_decided_pct
from funnel
order by approval_rate_decided_pct asc;


-- QUERY 4: why are Home Loans rejected? 
-- Finding: 80% (140 of 175) are High FOIR / Debt Burden; 8% Low Credit Score
select rejection_reason,
       count(*) as rejected_loans,
       round(100 * count(*) / sum(count(*)) over (), 2) as share_pct
from loans
where loan_type = 'Home Loan' and loan_status = 'Rejected'
group by rejection_reason
order by rejected_loans desc;


-- QUERY 5: funnel by sourcing_channel (lowest approval rate first)
-- Result (applications / approved / disbursed / decided / approval rate):
--   DSA 616 / 437 / 431 / 597 / 73.20 | Branch 1542 / 1090 / 1081 / 1482 / 73.55
--   Digital 761 / 543 / 535 / 730 / 74.38 | RM 81 / 61 / 61 / 78 / 78.21
-- Finding: DSA, Branch and Digital are almost the same (73.20% to 74.38%). RM is highest (78.21%)
--   but has only 81 applications, so the sample is too small to call it better.
--   Channel matters little; loan type matters much more (39.24% to 94.14%).
with funnel as (
select sourcing_channel,
       count(*)                 as applications,
       count(approval_date)     as approved_application,
       count(disbursement_date) as disbursed_loans,
       count(approval_date) + count(case when loan_status = 'Rejected' then loan_id end) as decided_applications
from loans
group by sourcing_channel)
select sourcing_channel, applications, approved_application, disbursed_loans, decided_applications,
       round(100 * disbursed_loans / approved_application, 2)        as approved_to_disbursed_pct,
       round(100 * disbursed_loans / applications, 2)                as application_to_disbursed_pct,
       round(100 * approved_application / decided_applications, 2)   as approval_rate_decided_pct
from funnel
order by approval_rate_decided_pct asc;

