-- NPA and asset quality
-- Database: meridian_clean
use meridian_clean;

-- Business question(s):
--   What is NPA % by count and by amount, by loan type and branch?

-- Definitions (written before the queries):
--   numerator: loans with npa_flag = 'Y'. I checked that this is the same as days_past_due > 90.
--   denominator: the live book = disbursed loans that still have outstanding_principal above 0. This is my main number.
--                Repaid loans cannot go bad, so they would only water the figure down.
--                I also show all disbursed loans (lifetime view) as a second number, with its own label.
--   filters / time window: no date filter. I use the loan book as it is in the data.
--   assumption: closed and foreclosed loans are not NPA. I checked this (all have 0 outstanding and flag N).
--               One loan is Written Off, flagged NPA, and still shows 70,000 outstanding. I keep it in as NPA.
--               npa_flag has no blanks. asset_classification is blank only for loans that were never disbursed.

-- Control checks (results from my runs):
--   1. npa_flag = 'Y' exactly when days_past_due > 90
--        flagged Y total = 37
--        flagged Y and dpd > 90 = 37
--        dpd > 90 and flag not Y = 0
--   2. NPA flag on a loan that was never disbursed = 0
--   3. asset_classification agrees with npa_flag
--        Standard, SMA-0, SMA-1, SMA-2 are all N (1966 + 46 + 40 + 19 = 2071)
--        NPA - Substandard, Doubtful, Loss are all Y (32 + 4 + 1 = 37)
--        blank classification = 892 (3000 - 2108 disbursed)
--   4. Closed and foreclosed loans: 704 and 135, all flag N, outstanding 0

-- Useful practice questions: S8.11, S8.12, S8.13, S8.14, S13.10


-- CONTROL QUERIES
select count(*) as flagged_y from loans where npa_flag = 'Y';
select count(*) as y_and_dpd_over_90 from loans where npa_flag = 'Y' and days_past_due > 90;
select count(*) as dpd_over_90_not_y from loans where npa_flag != 'Y' and days_past_due > 90;
select count(*) as y_not_disbursed from loans where npa_flag = 'Y' and disbursement_date is null;

select asset_classification, npa_flag, count(*) as loans
from loans
group by asset_classification, npa_flag;

select loan_status, npa_flag, count(*) as loans, sum(outstanding_principal) as outstanding
from loans
where disbursement_date is not null
group by loan_status, npa_flag;

-- days past due range for each class (run this and check the bands)
-- expected: Standard 0 | SMA-0 2 to 30 | SMA-1 32 to 60 | SMA-2 61 to 90 | NPA 93 and above
select asset_classification, min(days_past_due) as min_dpd, max(days_past_due) as max_dpd, count(*) as loans
from loans
where disbursement_date is not null
group by asset_classification
order by min_dpd;


-- QUERY 1: overall NPA % by count (main = live book, second = all disbursed)
-- result: disbursed_loans 2108, live_loans 1269, npa_loans 37, npa_pct_of_disbursed_loans 1.76, npa_pct_of_live_loans 2.92
select count(*) as disbursed_loans,
       sum(outstanding_principal > 0) as live_loans,
       sum(npa_flag = 'Y') as npa_loans,
       round(100 * sum(npa_flag = 'Y') / count(*), 2) as npa_pct_of_disbursed_loans,
       round(100 * sum(npa_flag = 'Y') / sum(outstanding_principal > 0), 2) as npa_pct_of_live_loans
from loans
where disbursement_date is not null;


-- QUERY 2: gross NPA % by amount
-- result: total_outstanding_loans 1136421341.52, npa_outstanding_loans 46695955.50, npa_pct_by_amount 4.11
select round(sum(outstanding_principal), 2) as total_outstanding_loans,
       round(sum(case when npa_flag = 'Y' then outstanding_principal else 0 end), 2) as npa_outstanding_loans,
       round(100 * sum(case when npa_flag = 'Y' then outstanding_principal else 0 end) / sum(outstanding_principal), 2) as npa_pct_by_amount
from loans
where disbursement_date is not null;


-- QUERY 3: NPA % by count for each loan type, highest first
-- result:
-- Education Loan	108	7	6.48
-- Business Loan	201	9	4.48
-- Auto Loan	243	7	2.88
-- Home Loan	110	3	2.73
-- Personal Loan	594	11	1.85
-- Gold Loan	852	0	0.00
select loan_type,
       count(*) as disbursed_loans,
       sum(npa_flag = 'Y') as npa_loans,
       round(100 * sum(npa_flag = 'Y') / count(*), 2) as npa_pct_by_count
from loans
where disbursement_date is not null
group by loan_type
order by npa_pct_by_count desc, loan_type;


-- QUERY 4: top 5 branches by NPA outstanding
-- result:
-- 1054	New Delhi - Court Road	1	10444135.11
-- 1016	Chennai - Sector 18	2	4033357.37
-- 1015	Ahmedabad - Station Road	1	3650532.76
-- 1048	Pune - Old Town	1	2992908.38
-- 1018	New Delhi - Civil Lines	2	2780646.64
select l.branch_id, b.branch_name,
       count(*) as npa_loans,
       round(sum(l.outstanding_principal), 2) as npa_outstanding
from loans l
join branches b on b.branch_id = l.branch_id
where l.npa_flag = 'Y'
group by l.branch_id, b.branch_name
order by npa_outstanding desc, l.branch_id
limit 5;


-- QUERY 5: asset quality buckets (Standard, SMA, NPA) with share of total outstanding
-- result:
-- Standard	1966	963355786.61	84.77
-- SMA	105	126369599.41	11.12
-- NPA	37	46695955.50	4.11
with buckets as (
  select case when asset_classification = 'Standard' then 'Standard'
              when asset_classification like 'SMA%' then 'SMA'
              else 'NPA' end as bucket,
         outstanding_principal
  from loans
  where disbursement_date is not null
)
select bucket,
       count(*) as loans,
       round(sum(outstanding_principal), 2) as outstanding,
       round(100 * sum(outstanding_principal) / sum(sum(outstanding_principal)) over (), 2) as pct_of_total_outstanding
from buckets
group by bucket
order by field(bucket, 'Standard', 'SMA', 'NPA');
