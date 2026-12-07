-- Churn: customers no longer active
-- Database: meridian_clean
use meridian_clean;

-- Business question(s):
--   Which customers had activity before the last 90 days but none in the last 90 days?

-- Definitions (write them before the query):
--   numerator: churned customers (customers whose latest customer-initiated transaction is before 3 Jul 2026)
--   denominator: all customers (3,000); the three groups Active, Churned and Never transacted add up to this
--   filters / time window: customer-initiated transactions only (channel <> 'System' and reversal_flag <> 'Y'),
--                 any status; window = last 90 days = 3 Jul 2026 to 30 Sep 2026 (snapshot date 30 Sep 2026)
--   assumption: failed, reversed and pending attempts count as activity (the customer tried);
--               a success-only version is run as a sensitivity check; ECS counted as customer activity;
--                customers with no qualifying transaction at all are "Never transacted", not churned

-- Control checks:

--   active in window + churned + never transacted = 3,000 customers
--   spot-check: customer 100001 = Active, 100016 = Churned, 100009 = Never transacted
--   rows after filters = 191,474 (213,231 - 21,439 system - 318 reversal entries)

-- QUERY:
with last_activity as (
  select customer_id,max(transaction_date) as last_activity_date
  from transactions
  where channel != 'System' and reversal_flag <> 'Y'
  group by customer_id
)
select case
         when a.last_activity_date >= '2026-07-03' then 'Active'
         when a.last_activity_date <  '2026-07-03' then 'Churned'
         else 'Never transacted'
       end as customer_group,
       count(*) as customers
from customers c
left join last_activity a
       on a.customer_id = c.customer_id
group by customer_group
order by customer_group;

-- Result: Active = 2775, Churned = 106, Never transacted = 119 , total = 3000 customers
-- Churn rate = churned / all customers = 106 / 3000 = 3.53%