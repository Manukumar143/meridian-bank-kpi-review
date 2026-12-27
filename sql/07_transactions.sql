-- Transaction failure rate (last 12 months)
-- Database: meridian_clean
use meridian_clean;

-- Business question(s):
--   What share of transactions failed in the last 12 months?

-- Definitions:
--   numerator:   transactions with transaction_status = 'Failed'
--   denominator: all transactions in the window (Success, Failed, Reversed, Pending)
--   filters / time window: transaction_date from 2025-10-01 to 2026-09-30 (the last 12 months of data)
--   assumption:  Reversed and Pending transactions are not failures. They stay in the denominator.

-- Control checks:
--   window rows = 118,740 (query below)

-- QUERY 1: 12-month failure rate
select count(*) as total_transactions,
       sum(transaction_status = 'Failed') as failed_transactions,
       round(100 * sum(transaction_status = 'Failed') / count(*), 2) as failed_pct
from transactions
where transaction_date between '2025-10-01' and '2026-09-30';
-- Result (run in MySQL): 118740 | 2667 | 2.25
-- Excel check: 2.25% (to be added in kpi_summary.xlsx)