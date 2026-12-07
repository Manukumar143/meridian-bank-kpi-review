-- Cohort retention (month-by-month grid)
-- Database: meridian_clean
use meridian_clean;

-- Business question(s):
--   Of the customers whose first Success transaction was in a given month (the cohort),
--   what % are still transacting 1, 2, 3 ... 6 months later?

-- Definitions (write them before the query):
--   cohort: month of the customer's first Success transaction
--   month number: months between the cohort month and the activity month (0 = cohort month)
--   numerator: customers in the cohort with a Success transaction in that month number
--   denominator: customers in the cohort (cohort size)
--   filters / time window: Success only; decide about channel 'System' and write it in assumptions
--   assumption:

-- Control checks:
--   month 0 = 100% for every cohort
--   cohort sizes add up to the customers with at least one Success transaction
--   the SQL grid equals the pandas grid

-- QUERY:
