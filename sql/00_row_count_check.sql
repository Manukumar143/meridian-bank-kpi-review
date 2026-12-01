show databases;
use meridian_clean;

-- expect: transactions 213231, accounts 4000, branches 60, account_holders 5000,complaints 2000,
-- credit_cards 2000,customers 3000, employees 638, loans 3000, merchants 300

select 'transactions' as tables, count(*) as rows_count from transactions
union all
select 'accounts', count(*) as rows_count from accounts
union all
select 'branches', count(*) as rows_count from  branches
union all
select 'account_holders', count(*) as rows_count from account_holders
union all
select 'complaints', count(*) as rows_count from complaints
union all
select 'credit_cards', count(*) as rows_count from credit_cards
union all
select 'customers', count(*) as rows_count from customers
union all
select 'employees', count(*) as rows_count from employees
union all 
select 'loans',count(*) as rows_count from loans
union all
select 'merchants', count(*) as rows_count from merchants;

select transaction_status, count(*) from transactions group by transaction_status;
select channel, count(*) from transactions group by channel;
select min(transaction_date), max(transaction_date) from transactions;

select count(*) as rows_total,
       count(customer_id) as with_customer,
       sum(channel = 'System') as system_rows,
       sum(reversal_flag = 'Y') as reversal_entry_rows
from transactions;

select o.transaction_id, o.transaction_date, o.transaction_status as original_status,
       r.transaction_date as reversal_date, r.transaction_type as reversal_type
from transactions r
join transactions o on o.reference_number = r.parent_reference_number
where r.reversal_flag = 'Y'
limit 10;

select count(approval_date) as approved,
       sum(loan_status not in ('Under Review', 'Withdrawn')) as decided,
       round(100 * count(approval_date) / sum(loan_status not in ('Under Review', 'Withdrawn')), 2) as approval_rate
from loans;

select npa_flag, min(days_past_due), max(days_past_due), count(*)
from loans
group by npa_flag;

select count(*) as all_loans, count(disbursement_date) as disbursed
from loans;

select sum(npa_flag = 'Y') as npa_loans,
       sum(npa_flag = 'Y' and disbursement_date is not null) as npa_and_disbursed
from loans;

select sum(case when npa_flag = 'Y' then outstanding_principal end) as npa_outstanding,
       sum(case when disbursement_date is not null then outstanding_principal end) as disbursed_outstanding,
       round(100 * sum(case when npa_flag = 'Y' then outstanding_principal end)
             / sum(case when disbursement_date is not null then outstanding_principal end), 2) as npa_pct_amount
from loans;

select card_status, count(*) as cards,
       sum(credit_limit) as total_limit, sum(outstanding_amount) as total_outstanding,
       100* sum(outstanding_amount)/ sum(credit_limit) as card_ut_ptg
from credit_cards
group by card_status;

select sla_breached_flag, count(*) as complaints, count(resolution_date) as resolved
from complaints
group by sla_breached_flag;