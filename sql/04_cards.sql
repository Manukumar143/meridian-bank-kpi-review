-- Credit cards: utilisation and delinquency
-- Database: meridian_clean
use meridian_clean;

-- Business question(s):
--   What is portfolio utilisation of Active cards and delinquency by card type?

-- Definitions (write them before the query):
--   numerator:
--   denominator:
--   filters / time window:
--   assumption:

-- Control checks:
--   2,000 cards in total
--   delinquency_flag = 'Y' exactly when days_past_due >= 30

-- Useful practice questions: S8.15, S8.16, S8.17


-- CONTROL CHECKS
select count(*)  as total_cards,
sum(delinquency_flag = 'Y') as delinquency_flag,
sum(case when days_past_due >= 30 then 1 else 0 end) as delinquency_days_past,
sum(case when days_past_due < 30 and delinquency_flag = 'Y' then 1 else 0 end) as no_delinquency,
sum(case when days_past_due >= 30  and delinquency_flag != 'Y' then 1 else 0 end) as over_30_but_not_flagged
from credit_cards;
-- Result: total_cards 2000, flagged Y 100, days_past_due >= 30 is 100, flagged but under 30 = 0, over 30 but not flagged = 0.
-- Both controls passed.
-- NULL check: count(*) 2000, days_past_due filled 2000, delinquency_flag filled 2000. No NULLs, so the controls are reliable.
-- ACTIVE CARD LIMIT CHECK
select count(*) as n, count(credit_limit) as limit_filled, sum(credit_limit = 0) as zero_limit
from credit_cards where card_status = 'Active';
-- Result: 1,447 Active cards, credit_limit filled on 1,447, zero limit on 0.
-- So no Active card has a missing or zero limit, and there is no division by zero for utilisation.
-- QUERY:

-- QUERY 1: overall utilisation of Active cards
select sum(outstanding_amount) as utilised_amount,
	   sum(credit_limit) as total_credit_limit,
       round(100 * sum(outstanding_amount) /  sum(credit_limit),2) as utilizition_pct,
       round(avg(utilization_percentage),2) as avg_util_pct
from credit_cards
where card_status ='Active';
-- Result: utilised 123,889,542.17 | total limit 438,745,000.00 | weighted utilisation 28.24% | simple average of per-card % 30.24%
-- Weighted (28.24%) is the portfolio number. The simple average (30.24%) gives every card the same weight.

-- QUERY 2: utilisation of Active cards by card type
select card_type,count(*), sum(outstanding_amount) as utilised_amount,
	   sum(credit_limit) as total_credit_limit,
       round(100 * sum(outstanding_amount) /  sum(credit_limit),2) as utilizition_pct,
       round(avg(utilization_percentage),2) as avg_util_pct
from credit_cards
where card_status ='Active'
group by card_type
order by card_type;
-- Result (card_type | Active cards | utilised | total limit | weighted % | simple avg %):
--   Business   | 173 |  29,744,217.44 | 105,855,000.00 | 28.10 | 28.89
--   Classic    | 230 |   3,949,262.46 |  13,630,000.00 | 28.97 | 29.06
--   Gold       | 259 |  12,580,540.90 |  42,665,000.00 | 29.49 | 29.96
--   Infinite   |  48 |  18,628,743.13 |  88,550,000.00 | 21.04 | 22.24
--   Platinum   | 270 |  30,719,164.02 |  95,145,000.00 | 32.29 | 32.32
--   Secured-FD | 359 |   5,045,376.94 |  15,935,000.00 | 31.66 | 31.42
--   Signature  | 108 |  23,222,237.28 |  76,965,000.00 | 30.17 | 30.02
-- Control: counts add to 1,447; utilised adds to 123,889,542.17; limits add to 438,745,000.00 (all match Query 1).

-- QUERY 3: card delinquency rate by card type (Active, Blocked, Hotlisted cards)
select  card_type,count(*) as total_cards,
sum(delinquency_flag = 'Y') as delinquency_flag,
round(100*sum(delinquency_flag = 'Y') / count(*),2) as delinquecy_pct
from credit_cards
where card_status in ('Active', 'Blocked', 'Hotlisted')
group by card_type;
-- Result (card_type | cards | delinquent | rate %):
--   Gold       | 269 | 22 | 8.18
--   Secured-FD | 373 | 27 | 7.24
--   Classic    | 238 |  8 | 3.36
--   Infinite   |  52 |  3 | 5.77
--   Signature  | 115 |  7 | 6.09
--   Business   | 180 | 14 | 7.78
--   Platinum   | 286 | 19 | 6.64
-- Control: cards add to 1,513 and delinquent cards add to 100, the same 100 flagged cards in the whole table.
-- So no Expired or Closed card is flagged, and leaving them out of the denominator drops no delinquent card.

-- QUERY 4: overall card delinquency rate (Active, Blocked, Hotlisted)
select count(*) as total_cards,
sum(delinquency_flag = 'Y') as delinquency_flag,
round(100*sum(delinquency_flag = 'Y') / count(*),2) as delinquecy_pct
from credit_cards
where card_status in ('Active', 'Blocked', 'Hotlisted');

-- Result: 1,513 cards | 100 delinquent | 6.61%. Matches the by-card-type totals.
