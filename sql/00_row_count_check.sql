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