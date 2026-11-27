-- Meridian Bank CLEAN practice dataset: typed MySQL 8.0 tables, loaded from the clean CSV files.
-- Run the whole script in MySQL Workbench. It needs local_infile enabled (SET GLOBAL local_infile = 1; and OPT_LOCAL_INFILE=1 in the connection).
-- Empty CSV fields are loaded as NULL. Foreign keys are added at the end, so they also show up in the Workbench ER diagram.

CREATE DATABASE IF NOT EXISTS meridian_clean CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE meridian_clean;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS branches;
CREATE TABLE branches (
  `branch_id` INTEGER PRIMARY KEY,
  `branch_code` VARCHAR(11),
  `branch_name` VARCHAR(80),
  `address_line` VARCHAR(150),
  `city` VARCHAR(50),
  `district` VARCHAR(60),
  `state` VARCHAR(40),
  `region` VARCHAR(15),
  `pincode` CHAR(6),
  `branch_category` VARCHAR(12),
  `branch_format` VARCHAR(20),
  `opening_date` DATE,
  `branch_status` VARCHAR(20),
  `closure_date` DATE,
  `merged_into_branch_id` INTEGER,
  `manager_id` INTEGER,
  `employee_count` INTEGER,
  `atm_count` INTEGER,
  `locker_facility` CHAR(1),
  `monthly_casa_target` BIGINT,
  `monthly_loan_target` BIGINT,
  `branch_grade` VARCHAR(3),
  `phone` VARCHAR(20)
);
LOAD DATA LOCAL INFILE 'C:/Users/itsbi/Downloads/DataAnalyst_Job_Prep/01_Project_Meridian_Bank/data/branches.csv'
INTO TABLE branches
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@v_branch_id, @v_branch_code, @v_branch_name, @v_address_line, @v_city, @v_district, @v_state, @v_region, @v_pincode, @v_branch_category, @v_branch_format, @v_opening_date, @v_branch_status, @v_closure_date, @v_merged_into_branch_id, @v_manager_id, @v_employee_count, @v_atm_count, @v_locker_facility, @v_monthly_casa_target, @v_monthly_loan_target, @v_branch_grade, @v_phone)
SET `branch_id` = NULLIF(@v_branch_id, ''),
  `branch_code` = NULLIF(@v_branch_code, ''),
  `branch_name` = NULLIF(@v_branch_name, ''),
  `address_line` = NULLIF(@v_address_line, ''),
  `city` = NULLIF(@v_city, ''),
  `district` = NULLIF(@v_district, ''),
  `state` = NULLIF(@v_state, ''),
  `region` = NULLIF(@v_region, ''),
  `pincode` = NULLIF(@v_pincode, ''),
  `branch_category` = NULLIF(@v_branch_category, ''),
  `branch_format` = NULLIF(@v_branch_format, ''),
  `opening_date` = NULLIF(@v_opening_date, ''),
  `branch_status` = NULLIF(@v_branch_status, ''),
  `closure_date` = NULLIF(@v_closure_date, ''),
  `merged_into_branch_id` = NULLIF(@v_merged_into_branch_id, ''),
  `manager_id` = NULLIF(@v_manager_id, ''),
  `employee_count` = NULLIF(@v_employee_count, ''),
  `atm_count` = NULLIF(@v_atm_count, ''),
  `locker_facility` = NULLIF(@v_locker_facility, ''),
  `monthly_casa_target` = NULLIF(@v_monthly_casa_target, ''),
  `monthly_loan_target` = NULLIF(@v_monthly_loan_target, ''),
  `branch_grade` = NULLIF(@v_branch_grade, ''),
  `phone` = NULLIF(@v_phone, '');

DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
  `employee_id` INTEGER PRIMARY KEY,
  `employee_code` VARCHAR(10),
  `full_name` VARCHAR(80),
  `designation` VARCHAR(30),
  `department` VARCHAR(40),
  `branch_id` INTEGER,
  `date_of_joining` DATE,
  `date_of_exit` DATE,
  `employment_status` VARCHAR(15),
  `grade` VARCHAR(4),
  `reporting_manager_id` INTEGER
);
LOAD DATA LOCAL INFILE 'C:/Users/itsbi/Downloads/DataAnalyst_Job_Prep/01_Project_Meridian_Bank/data/employees.csv'
INTO TABLE employees
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@v_employee_id, @v_employee_code, @v_full_name, @v_designation, @v_department, @v_branch_id, @v_date_of_joining, @v_date_of_exit, @v_employment_status, @v_grade, @v_reporting_manager_id)
SET `employee_id` = NULLIF(@v_employee_id, ''),
  `employee_code` = NULLIF(@v_employee_code, ''),
  `full_name` = NULLIF(@v_full_name, ''),
  `designation` = NULLIF(@v_designation, ''),
  `department` = NULLIF(@v_department, ''),
  `branch_id` = NULLIF(@v_branch_id, ''),
  `date_of_joining` = NULLIF(@v_date_of_joining, ''),
  `date_of_exit` = NULLIF(@v_date_of_exit, ''),
  `employment_status` = NULLIF(@v_employment_status, ''),
  `grade` = NULLIF(@v_grade, ''),
  `reporting_manager_id` = NULLIF(@v_reporting_manager_id, '');

DROP TABLE IF EXISTS merchants;
CREATE TABLE merchants (
  `merchant_id` INTEGER PRIMARY KEY,
  `merchant_vpa_or_tid` VARCHAR(60),
  `merchant_name` VARCHAR(100),
  `mcc_code` CHAR(4),
  `merchant_category` VARCHAR(40),
  `merchant_type` VARCHAR(10),
  `city` VARCHAR(50),
  `state` VARCHAR(40),
  `onboarding_date` DATE,
  `merchant_risk_tier` VARCHAR(10)
);
LOAD DATA LOCAL INFILE 'C:/Users/itsbi/Downloads/DataAnalyst_Job_Prep/01_Project_Meridian_Bank/data/merchants.csv'
INTO TABLE merchants
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@v_merchant_id, @v_merchant_vpa_or_tid, @v_merchant_name, @v_mcc_code, @v_merchant_category, @v_merchant_type, @v_city, @v_state, @v_onboarding_date, @v_merchant_risk_tier)
SET `merchant_id` = NULLIF(@v_merchant_id, ''),
  `merchant_vpa_or_tid` = NULLIF(@v_merchant_vpa_or_tid, ''),
  `merchant_name` = NULLIF(@v_merchant_name, ''),
  `mcc_code` = NULLIF(@v_mcc_code, ''),
  `merchant_category` = NULLIF(@v_merchant_category, ''),
  `merchant_type` = NULLIF(@v_merchant_type, ''),
  `city` = NULLIF(@v_city, ''),
  `state` = NULLIF(@v_state, ''),
  `onboarding_date` = NULLIF(@v_onboarding_date, ''),
  `merchant_risk_tier` = NULLIF(@v_merchant_risk_tier, '');

DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
  `customer_id` INTEGER PRIMARY KEY,
  `customer_reference_number` VARCHAR(12),
  `customer_type` VARCHAR(20),
  `first_name` VARCHAR(80),
  `middle_name` VARCHAR(50),
  `last_name` VARCHAR(50),
  `date_of_birth` DATE,
  `gender` VARCHAR(10),
  `marital_status` VARCHAR(10),
  `pan_masked` VARCHAR(10),
  `mobile_number` VARCHAR(20),
  `email` VARCHAR(100),
  `mobile_verified_flag` CHAR(1),
  `email_verified_flag` CHAR(1),
  `address_city` VARCHAR(50),
  `address_state` VARCHAR(40),
  `pincode` VARCHAR(10),
  `residential_status` VARCHAR(10),
  `customer_segment` VARCHAR(20),
  `occupation` VARCHAR(40),
  `employer_type` VARCHAR(20),
  `annual_income` BIGINT,
  `credit_score` INTEGER,
  `credit_score_date` DATE,
  `customer_since` DATE,
  `customer_status` VARCHAR(15),
  `risk_category` VARCHAR(10),
  `kyc_status` VARCHAR(15),
  `kyc_last_updated` DATE,
  `preferred_channel` VARCHAR(20),
  `preferred_language` VARCHAR(15),
  `relationship_manager_id` INTEGER,
  `home_branch_id` INTEGER,
  `marketing_opt_in` CHAR(1),
  `last_activity_date` DATE,
  `customer_rating` SMALLINT,
  `source_system` VARCHAR(15),
  `created_at` DATETIME,
  `updated_at` DATETIME
);
LOAD DATA LOCAL INFILE 'C:/Users/itsbi/Downloads/DataAnalyst_Job_Prep/01_Project_Meridian_Bank/data/customers.csv'
INTO TABLE customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@v_customer_id, @v_customer_reference_number, @v_customer_type, @v_first_name, @v_middle_name, @v_last_name, @v_date_of_birth, @v_gender, @v_marital_status, @v_pan_masked, @v_mobile_number, @v_email, @v_mobile_verified_flag, @v_email_verified_flag, @v_address_city, @v_address_state, @v_pincode, @v_residential_status, @v_customer_segment, @v_occupation, @v_employer_type, @v_annual_income, @v_credit_score, @v_credit_score_date, @v_customer_since, @v_customer_status, @v_risk_category, @v_kyc_status, @v_kyc_last_updated, @v_preferred_channel, @v_preferred_language, @v_relationship_manager_id, @v_home_branch_id, @v_marketing_opt_in, @v_last_activity_date, @v_customer_rating, @v_source_system, @v_created_at, @v_updated_at)
SET `customer_id` = NULLIF(@v_customer_id, ''),
  `customer_reference_number` = NULLIF(@v_customer_reference_number, ''),
  `customer_type` = NULLIF(@v_customer_type, ''),
  `first_name` = NULLIF(@v_first_name, ''),
  `middle_name` = NULLIF(@v_middle_name, ''),
  `last_name` = NULLIF(@v_last_name, ''),
  `date_of_birth` = NULLIF(@v_date_of_birth, ''),
  `gender` = NULLIF(@v_gender, ''),
  `marital_status` = NULLIF(@v_marital_status, ''),
  `pan_masked` = NULLIF(@v_pan_masked, ''),
  `mobile_number` = NULLIF(@v_mobile_number, ''),
  `email` = NULLIF(@v_email, ''),
  `mobile_verified_flag` = NULLIF(@v_mobile_verified_flag, ''),
  `email_verified_flag` = NULLIF(@v_email_verified_flag, ''),
  `address_city` = NULLIF(@v_address_city, ''),
  `address_state` = NULLIF(@v_address_state, ''),
  `pincode` = NULLIF(@v_pincode, ''),
  `residential_status` = NULLIF(@v_residential_status, ''),
  `customer_segment` = NULLIF(@v_customer_segment, ''),
  `occupation` = NULLIF(@v_occupation, ''),
  `employer_type` = NULLIF(@v_employer_type, ''),
  `annual_income` = NULLIF(@v_annual_income, ''),
  `credit_score` = NULLIF(@v_credit_score, ''),
  `credit_score_date` = NULLIF(@v_credit_score_date, ''),
  `customer_since` = NULLIF(@v_customer_since, ''),
  `customer_status` = NULLIF(@v_customer_status, ''),
  `risk_category` = NULLIF(@v_risk_category, ''),
  `kyc_status` = NULLIF(@v_kyc_status, ''),
  `kyc_last_updated` = NULLIF(@v_kyc_last_updated, ''),
  `preferred_channel` = NULLIF(@v_preferred_channel, ''),
  `preferred_language` = NULLIF(@v_preferred_language, ''),
  `relationship_manager_id` = NULLIF(@v_relationship_manager_id, ''),
  `home_branch_id` = NULLIF(@v_home_branch_id, ''),
  `marketing_opt_in` = NULLIF(@v_marketing_opt_in, ''),
  `last_activity_date` = NULLIF(@v_last_activity_date, ''),
  `customer_rating` = NULLIF(@v_customer_rating, ''),
  `source_system` = NULLIF(@v_source_system, ''),
  `created_at` = NULLIF(@v_created_at, ''),
  `updated_at` = NULLIF(@v_updated_at, '');

DROP TABLE IF EXISTS accounts;
CREATE TABLE accounts (
  `account_id` INTEGER PRIMARY KEY,
  `account_number` VARCHAR(14),
  `customer_id` INTEGER,
  `branch_id` INTEGER,
  `product_code` VARCHAR(8),
  `account_type` VARCHAR(20),
  `account_holder_type` VARCHAR(15),
  `mode_of_operation` VARCHAR(30),
  `account_status` VARCHAR(12),
  `opening_date` DATE,
  `closing_date` DATE,
  `closure_reason` VARCHAR(40),
  `currency` CHAR(3),
  `available_balance` DECIMAL(15,2),
  `ledger_balance` DECIMAL(15,2),
  `average_monthly_balance` DECIMAL(15,2),
  `minimum_balance_required` DECIMAL(10,2),
  `interest_rate` DECIMAL(5,2),
  `overdraft_limit` DECIMAL(14,2),
  `nominee_available` CHAR(1),
  `dormant_flag` CHAR(1),
  `debit_card_issued` CHAR(1),
  `cheque_book_issued` CHAR(1),
  `last_transaction_date` DATE
);
LOAD DATA LOCAL INFILE 'C:/Users/itsbi/Downloads/DataAnalyst_Job_Prep/01_Project_Meridian_Bank/data/accounts.csv'
INTO TABLE accounts
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@v_account_id, @v_account_number, @v_customer_id, @v_branch_id, @v_product_code, @v_account_type, @v_account_holder_type, @v_mode_of_operation, @v_account_status, @v_opening_date, @v_closing_date, @v_closure_reason, @v_currency, @v_available_balance, @v_ledger_balance, @v_average_monthly_balance, @v_minimum_balance_required, @v_interest_rate, @v_overdraft_limit, @v_nominee_available, @v_dormant_flag, @v_debit_card_issued, @v_cheque_book_issued, @v_last_transaction_date)
SET `account_id` = NULLIF(@v_account_id, ''),
  `account_number` = NULLIF(@v_account_number, ''),
  `customer_id` = NULLIF(@v_customer_id, ''),
  `branch_id` = NULLIF(@v_branch_id, ''),
  `product_code` = NULLIF(@v_product_code, ''),
  `account_type` = NULLIF(@v_account_type, ''),
  `account_holder_type` = NULLIF(@v_account_holder_type, ''),
  `mode_of_operation` = NULLIF(@v_mode_of_operation, ''),
  `account_status` = NULLIF(@v_account_status, ''),
  `opening_date` = NULLIF(@v_opening_date, ''),
  `closing_date` = NULLIF(@v_closing_date, ''),
  `closure_reason` = NULLIF(@v_closure_reason, ''),
  `currency` = NULLIF(@v_currency, ''),
  `available_balance` = NULLIF(@v_available_balance, ''),
  `ledger_balance` = NULLIF(@v_ledger_balance, ''),
  `average_monthly_balance` = NULLIF(@v_average_monthly_balance, ''),
  `minimum_balance_required` = NULLIF(@v_minimum_balance_required, ''),
  `interest_rate` = NULLIF(@v_interest_rate, ''),
  `overdraft_limit` = NULLIF(@v_overdraft_limit, ''),
  `nominee_available` = NULLIF(@v_nominee_available, ''),
  `dormant_flag` = NULLIF(@v_dormant_flag, ''),
  `debit_card_issued` = NULLIF(@v_debit_card_issued, ''),
  `cheque_book_issued` = NULLIF(@v_cheque_book_issued, ''),
  `last_transaction_date` = NULLIF(@v_last_transaction_date, '');

DROP TABLE IF EXISTS account_holders;
CREATE TABLE account_holders (
  `account_holder_id` INTEGER PRIMARY KEY,
  `account_id` INTEGER,
  `customer_id` INTEGER,
  `holder_role` VARCHAR(25),
  `holder_sequence` SMALLINT,
  `added_date` DATE,
  `removed_date` DATE
);
LOAD DATA LOCAL INFILE 'C:/Users/itsbi/Downloads/DataAnalyst_Job_Prep/01_Project_Meridian_Bank/data/account_holders.csv'
INTO TABLE account_holders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@v_account_holder_id, @v_account_id, @v_customer_id, @v_holder_role, @v_holder_sequence, @v_added_date, @v_removed_date)
SET `account_holder_id` = NULLIF(@v_account_holder_id, ''),
  `account_id` = NULLIF(@v_account_id, ''),
  `customer_id` = NULLIF(@v_customer_id, ''),
  `holder_role` = NULLIF(@v_holder_role, ''),
  `holder_sequence` = NULLIF(@v_holder_sequence, ''),
  `added_date` = NULLIF(@v_added_date, ''),
  `removed_date` = NULLIF(@v_removed_date, '');

DROP TABLE IF EXISTS loans;
CREATE TABLE loans (
  `loan_id` INTEGER PRIMARY KEY,
  `application_number` VARCHAR(14),
  `loan_account_number` VARCHAR(20),
  `customer_id` INTEGER,
  `co_applicant_customer_id` INTEGER,
  `branch_id` INTEGER,
  `loan_officer_id` INTEGER,
  `loan_type` VARCHAR(20),
  `sourcing_channel` VARCHAR(10),
  `application_date` DATE,
  `approval_date` DATE,
  `disbursement_date` DATE,
  `loan_amount` DECIMAL(14,2),
  `sanctioned_amount` DECIMAL(14,2),
  `disbursed_amount` DECIMAL(14,2),
  `interest_rate` DECIMAL(5,2),
  `interest_type` VARCHAR(10),
  `tenure_months` INTEGER,
  `emi_amount` DECIMAL(12,2),
  `emis_paid` INTEGER,
  `outstanding_principal` DECIMAL(14,2),
  `outstanding_interest` DECIMAL(14,2),
  `overdue_amount` DECIMAL(14,2),
  `days_past_due` INTEGER,
  `asset_classification` VARCHAR(20),
  `npa_flag` CHAR(1),
  `npa_date` DATE,
  `repayment_status` VARCHAR(10),
  `loan_status` VARCHAR(15),
  `closure_date` DATE,
  `collateral_type` VARCHAR(30),
  `collateral_value` DECIMAL(14,2),
  `credit_score_at_approval` INTEGER,
  `rejection_reason` VARCHAR(40),
  `repayment_account_id` INTEGER
);
LOAD DATA LOCAL INFILE 'C:/Users/itsbi/Downloads/DataAnalyst_Job_Prep/01_Project_Meridian_Bank/data/loans.csv'
INTO TABLE loans
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@v_loan_id, @v_application_number, @v_loan_account_number, @v_customer_id, @v_co_applicant_customer_id, @v_branch_id, @v_loan_officer_id, @v_loan_type, @v_sourcing_channel, @v_application_date, @v_approval_date, @v_disbursement_date, @v_loan_amount, @v_sanctioned_amount, @v_disbursed_amount, @v_interest_rate, @v_interest_type, @v_tenure_months, @v_emi_amount, @v_emis_paid, @v_outstanding_principal, @v_outstanding_interest, @v_overdue_amount, @v_days_past_due, @v_asset_classification, @v_npa_flag, @v_npa_date, @v_repayment_status, @v_loan_status, @v_closure_date, @v_collateral_type, @v_collateral_value, @v_credit_score_at_approval, @v_rejection_reason, @v_repayment_account_id)
SET `loan_id` = NULLIF(@v_loan_id, ''),
  `application_number` = NULLIF(@v_application_number, ''),
  `loan_account_number` = NULLIF(@v_loan_account_number, ''),
  `customer_id` = NULLIF(@v_customer_id, ''),
  `co_applicant_customer_id` = NULLIF(@v_co_applicant_customer_id, ''),
  `branch_id` = NULLIF(@v_branch_id, ''),
  `loan_officer_id` = NULLIF(@v_loan_officer_id, ''),
  `loan_type` = NULLIF(@v_loan_type, ''),
  `sourcing_channel` = NULLIF(@v_sourcing_channel, ''),
  `application_date` = NULLIF(@v_application_date, ''),
  `approval_date` = NULLIF(@v_approval_date, ''),
  `disbursement_date` = NULLIF(@v_disbursement_date, ''),
  `loan_amount` = NULLIF(@v_loan_amount, ''),
  `sanctioned_amount` = NULLIF(@v_sanctioned_amount, ''),
  `disbursed_amount` = NULLIF(@v_disbursed_amount, ''),
  `interest_rate` = NULLIF(@v_interest_rate, ''),
  `interest_type` = NULLIF(@v_interest_type, ''),
  `tenure_months` = NULLIF(@v_tenure_months, ''),
  `emi_amount` = NULLIF(@v_emi_amount, ''),
  `emis_paid` = NULLIF(@v_emis_paid, ''),
  `outstanding_principal` = NULLIF(@v_outstanding_principal, ''),
  `outstanding_interest` = NULLIF(@v_outstanding_interest, ''),
  `overdue_amount` = NULLIF(@v_overdue_amount, ''),
  `days_past_due` = NULLIF(@v_days_past_due, ''),
  `asset_classification` = NULLIF(@v_asset_classification, ''),
  `npa_flag` = NULLIF(@v_npa_flag, ''),
  `npa_date` = NULLIF(@v_npa_date, ''),
  `repayment_status` = NULLIF(@v_repayment_status, ''),
  `loan_status` = NULLIF(@v_loan_status, ''),
  `closure_date` = NULLIF(@v_closure_date, ''),
  `collateral_type` = NULLIF(@v_collateral_type, ''),
  `collateral_value` = NULLIF(@v_collateral_value, ''),
  `credit_score_at_approval` = NULLIF(@v_credit_score_at_approval, ''),
  `rejection_reason` = NULLIF(@v_rejection_reason, ''),
  `repayment_account_id` = NULLIF(@v_repayment_account_id, '');

DROP TABLE IF EXISTS credit_cards;
CREATE TABLE credit_cards (
  `card_id` INTEGER PRIMARY KEY,
  `card_token` VARCHAR(18),
  `card_number_masked` VARCHAR(19),
  `customer_id` INTEGER,
  `account_id` INTEGER,
  `primary_card_id` INTEGER,
  `card_type` VARCHAR(15),
  `card_network` VARCHAR(12),
  `issue_date` DATE,
  `activation_date` DATE,
  `expiry_date` DATE,
  `closure_date` DATE,
  `credit_limit` DECIMAL(12,2),
  `available_credit` DECIMAL(12,2),
  `outstanding_amount` DECIMAL(12,2),
  `minimum_due` DECIMAL(12,2),
  `statement_date` DATE,
  `payment_due_date` DATE,
  `last_payment_date` DATE,
  `last_payment_amount` DECIMAL(12,2),
  `payment_status` VARCHAR(15),
  `utilization_percentage` DECIMAL(5,2),
  `card_status` VARCHAR(12),
  `block_reason` VARCHAR(40),
  `cash_withdrawal_limit` DECIMAL(10,2),
  `annual_fee` DECIMAL(8,2),
  `fee_waived_flag` CHAR(1),
  `reward_points` INTEGER,
  `days_past_due` INTEGER,
  `delinquency_flag` CHAR(1),
  `credit_score_at_issue` INTEGER
);
LOAD DATA LOCAL INFILE 'C:/Users/itsbi/Downloads/DataAnalyst_Job_Prep/01_Project_Meridian_Bank/data/credit_cards.csv'
INTO TABLE credit_cards
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@v_card_id, @v_card_token, @v_card_number_masked, @v_customer_id, @v_account_id, @v_primary_card_id, @v_card_type, @v_card_network, @v_issue_date, @v_activation_date, @v_expiry_date, @v_closure_date, @v_credit_limit, @v_available_credit, @v_outstanding_amount, @v_minimum_due, @v_statement_date, @v_payment_due_date, @v_last_payment_date, @v_last_payment_amount, @v_payment_status, @v_utilization_percentage, @v_card_status, @v_block_reason, @v_cash_withdrawal_limit, @v_annual_fee, @v_fee_waived_flag, @v_reward_points, @v_days_past_due, @v_delinquency_flag, @v_credit_score_at_issue)
SET `card_id` = NULLIF(@v_card_id, ''),
  `card_token` = NULLIF(@v_card_token, ''),
  `card_number_masked` = NULLIF(@v_card_number_masked, ''),
  `customer_id` = NULLIF(@v_customer_id, ''),
  `account_id` = NULLIF(@v_account_id, ''),
  `primary_card_id` = NULLIF(@v_primary_card_id, ''),
  `card_type` = NULLIF(@v_card_type, ''),
  `card_network` = NULLIF(@v_card_network, ''),
  `issue_date` = NULLIF(@v_issue_date, ''),
  `activation_date` = NULLIF(@v_activation_date, ''),
  `expiry_date` = NULLIF(@v_expiry_date, ''),
  `closure_date` = NULLIF(@v_closure_date, ''),
  `credit_limit` = NULLIF(@v_credit_limit, ''),
  `available_credit` = NULLIF(@v_available_credit, ''),
  `outstanding_amount` = NULLIF(@v_outstanding_amount, ''),
  `minimum_due` = NULLIF(@v_minimum_due, ''),
  `statement_date` = NULLIF(@v_statement_date, ''),
  `payment_due_date` = NULLIF(@v_payment_due_date, ''),
  `last_payment_date` = NULLIF(@v_last_payment_date, ''),
  `last_payment_amount` = NULLIF(@v_last_payment_amount, ''),
  `payment_status` = NULLIF(@v_payment_status, ''),
  `utilization_percentage` = NULLIF(@v_utilization_percentage, ''),
  `card_status` = NULLIF(@v_card_status, ''),
  `block_reason` = NULLIF(@v_block_reason, ''),
  `cash_withdrawal_limit` = NULLIF(@v_cash_withdrawal_limit, ''),
  `annual_fee` = NULLIF(@v_annual_fee, ''),
  `fee_waived_flag` = NULLIF(@v_fee_waived_flag, ''),
  `reward_points` = NULLIF(@v_reward_points, ''),
  `days_past_due` = NULLIF(@v_days_past_due, ''),
  `delinquency_flag` = NULLIF(@v_delinquency_flag, ''),
  `credit_score_at_issue` = NULLIF(@v_credit_score_at_issue, '');

DROP TABLE IF EXISTS transactions;
CREATE TABLE transactions (
  `transaction_id` BIGINT PRIMARY KEY,
  `account_id` INTEGER,
  `customer_id` INTEGER,
  `transaction_date` DATE,
  `transaction_time` TIME,
  `value_date` DATE,
  `transaction_type` VARCHAR(40),
  `transaction_category` VARCHAR(30),
  `debit_credit` CHAR(2),
  `transaction_amount` DECIMAL(15,2),
  `currency` CHAR(3),
  `balance_after_transaction` DECIMAL(15,2),
  `channel` VARCHAR(20),
  `payment_method` VARCHAR(30),
  `merchant_id` INTEGER,
  `merchant_category` VARCHAR(40),
  `branch_id` INTEGER,
  `location_city` VARCHAR(50),
  `transaction_status` VARCHAR(12),
  `failed_transaction_reason` VARCHAR(50),
  `reversal_flag` CHAR(1),
  `parent_reference_number` VARCHAR(30),
  `reference_number` VARCHAR(30),
  `beneficiary_type` VARCHAR(25),
  `beneficiary_account_masked` VARCHAR(16),
  `beneficiary_ifsc_prefix` VARCHAR(4),
  `loan_id` INTEGER,
  `card_id` INTEGER,
  `fraud_flag` CHAR(1),
  `risk_score` SMALLINT,
  `source_system` VARCHAR(15),
  `ingestion_timestamp` DATETIME
);
LOAD DATA LOCAL INFILE 'C:/Users/itsbi/Downloads/DataAnalyst_Job_Prep/01_Project_Meridian_Bank/data/transactions.csv'
INTO TABLE transactions
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@v_transaction_id, @v_account_id, @v_customer_id, @v_transaction_date, @v_transaction_time, @v_value_date, @v_transaction_type, @v_transaction_category, @v_debit_credit, @v_transaction_amount, @v_currency, @v_balance_after_transaction, @v_channel, @v_payment_method, @v_merchant_id, @v_merchant_category, @v_branch_id, @v_location_city, @v_transaction_status, @v_failed_transaction_reason, @v_reversal_flag, @v_parent_reference_number, @v_reference_number, @v_beneficiary_type, @v_beneficiary_account_masked, @v_beneficiary_ifsc_prefix, @v_loan_id, @v_card_id, @v_fraud_flag, @v_risk_score, @v_source_system, @v_ingestion_timestamp)
SET `transaction_id` = NULLIF(@v_transaction_id, ''),
  `account_id` = NULLIF(@v_account_id, ''),
  `customer_id` = NULLIF(@v_customer_id, ''),
  `transaction_date` = NULLIF(@v_transaction_date, ''),
  `transaction_time` = NULLIF(@v_transaction_time, ''),
  `value_date` = NULLIF(@v_value_date, ''),
  `transaction_type` = NULLIF(@v_transaction_type, ''),
  `transaction_category` = NULLIF(@v_transaction_category, ''),
  `debit_credit` = NULLIF(@v_debit_credit, ''),
  `transaction_amount` = NULLIF(@v_transaction_amount, ''),
  `currency` = NULLIF(@v_currency, ''),
  `balance_after_transaction` = NULLIF(@v_balance_after_transaction, ''),
  `channel` = NULLIF(@v_channel, ''),
  `payment_method` = NULLIF(@v_payment_method, ''),
  `merchant_id` = NULLIF(@v_merchant_id, ''),
  `merchant_category` = NULLIF(@v_merchant_category, ''),
  `branch_id` = NULLIF(@v_branch_id, ''),
  `location_city` = NULLIF(@v_location_city, ''),
  `transaction_status` = NULLIF(@v_transaction_status, ''),
  `failed_transaction_reason` = NULLIF(@v_failed_transaction_reason, ''),
  `reversal_flag` = NULLIF(@v_reversal_flag, ''),
  `parent_reference_number` = NULLIF(@v_parent_reference_number, ''),
  `reference_number` = NULLIF(@v_reference_number, ''),
  `beneficiary_type` = NULLIF(@v_beneficiary_type, ''),
  `beneficiary_account_masked` = NULLIF(@v_beneficiary_account_masked, ''),
  `beneficiary_ifsc_prefix` = NULLIF(@v_beneficiary_ifsc_prefix, ''),
  `loan_id` = NULLIF(@v_loan_id, ''),
  `card_id` = NULLIF(@v_card_id, ''),
  `fraud_flag` = NULLIF(@v_fraud_flag, ''),
  `risk_score` = NULLIF(@v_risk_score, ''),
  `source_system` = NULLIF(@v_source_system, ''),
  `ingestion_timestamp` = NULLIF(@v_ingestion_timestamp, '');

DROP TABLE IF EXISTS complaints;
CREATE TABLE complaints (
  `complaint_id` INTEGER PRIMARY KEY,
  `complaint_reference` VARCHAR(20),
  `customer_id` INTEGER,
  `account_id` INTEGER,
  `card_id` INTEGER,
  `loan_id` INTEGER,
  `transaction_id` BIGINT,
  `branch_id` INTEGER,
  `complaint_date` DATE,
  `complaint_timestamp` DATETIME,
  `complaint_category` VARCHAR(25),
  `complaint_subcategory` VARCHAR(70),
  `complaint_channel` VARCHAR(20),
  `priority` VARCHAR(10),
  `complaint_status` VARCHAR(12),
  `assigned_team` VARCHAR(40),
  `first_response_date` DATE,
  `resolution_date` DATE,
  `resolution_time_hours` DECIMAL(8,1),
  `sla_days` SMALLINT,
  `sla_breached_flag` CHAR(1),
  `resolution_type` VARCHAR(20),
  `compensation_amount` DECIMAL(10,2),
  `customer_satisfaction_score` SMALLINT,
  `complaint_description` TEXT,
  `escalation_flag` CHAR(1),
  `escalation_level` VARCHAR(30),
  `reopened_flag` CHAR(1)
);
LOAD DATA LOCAL INFILE 'C:/Users/itsbi/Downloads/DataAnalyst_Job_Prep/01_Project_Meridian_Bank/data/complaints.csv'
INTO TABLE complaints
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(@v_complaint_id, @v_complaint_reference, @v_customer_id, @v_account_id, @v_card_id, @v_loan_id, @v_transaction_id, @v_branch_id, @v_complaint_date, @v_complaint_timestamp, @v_complaint_category, @v_complaint_subcategory, @v_complaint_channel, @v_priority, @v_complaint_status, @v_assigned_team, @v_first_response_date, @v_resolution_date, @v_resolution_time_hours, @v_sla_days, @v_sla_breached_flag, @v_resolution_type, @v_compensation_amount, @v_customer_satisfaction_score, @v_complaint_description, @v_escalation_flag, @v_escalation_level, @v_reopened_flag)
SET `complaint_id` = NULLIF(@v_complaint_id, ''),
  `complaint_reference` = NULLIF(@v_complaint_reference, ''),
  `customer_id` = NULLIF(@v_customer_id, ''),
  `account_id` = NULLIF(@v_account_id, ''),
  `card_id` = NULLIF(@v_card_id, ''),
  `loan_id` = NULLIF(@v_loan_id, ''),
  `transaction_id` = NULLIF(@v_transaction_id, ''),
  `branch_id` = NULLIF(@v_branch_id, ''),
  `complaint_date` = NULLIF(@v_complaint_date, ''),
  `complaint_timestamp` = NULLIF(@v_complaint_timestamp, ''),
  `complaint_category` = NULLIF(@v_complaint_category, ''),
  `complaint_subcategory` = NULLIF(@v_complaint_subcategory, ''),
  `complaint_channel` = NULLIF(@v_complaint_channel, ''),
  `priority` = NULLIF(@v_priority, ''),
  `complaint_status` = NULLIF(@v_complaint_status, ''),
  `assigned_team` = NULLIF(@v_assigned_team, ''),
  `first_response_date` = NULLIF(@v_first_response_date, ''),
  `resolution_date` = NULLIF(@v_resolution_date, ''),
  `resolution_time_hours` = NULLIF(@v_resolution_time_hours, ''),
  `sla_days` = NULLIF(@v_sla_days, ''),
  `sla_breached_flag` = NULLIF(@v_sla_breached_flag, ''),
  `resolution_type` = NULLIF(@v_resolution_type, ''),
  `compensation_amount` = NULLIF(@v_compensation_amount, ''),
  `customer_satisfaction_score` = NULLIF(@v_customer_satisfaction_score, ''),
  `complaint_description` = NULLIF(@v_complaint_description, ''),
  `escalation_flag` = NULLIF(@v_escalation_flag, ''),
  `escalation_level` = NULLIF(@v_escalation_level, ''),
  `reopened_flag` = NULLIF(@v_reopened_flag, '');

SET FOREIGN_KEY_CHECKS = 1;

-- Helpful indexes
CREATE INDEX idx_txn_account ON transactions(account_id);
CREATE INDEX idx_txn_customer ON transactions(customer_id);
CREATE INDEX idx_txn_date ON transactions(transaction_date);
CREATE INDEX idx_txn_ref ON transactions(reference_number);
CREATE INDEX idx_acc_customer ON accounts(customer_id);
CREATE INDEX idx_loan_customer ON loans(customer_id);
CREATE INDEX idx_card_customer ON credit_cards(customer_id);
CREATE INDEX idx_cmp_customer ON complaints(customer_id);
CREATE INDEX idx_holder_account ON account_holders(account_id);

-- Foreign keys (the clean data satisfies all of them)
ALTER TABLE branches ADD CONSTRAINT fk_branches_merged_into_branch_id FOREIGN KEY (merged_into_branch_id) REFERENCES branches(branch_id);
ALTER TABLE branches ADD CONSTRAINT fk_branches_manager_id FOREIGN KEY (manager_id) REFERENCES employees(employee_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_branch_id FOREIGN KEY (branch_id) REFERENCES branches(branch_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_reporting_manager_id FOREIGN KEY (reporting_manager_id) REFERENCES employees(employee_id);
ALTER TABLE customers ADD CONSTRAINT fk_customers_relationship_manager_id FOREIGN KEY (relationship_manager_id) REFERENCES employees(employee_id);
ALTER TABLE customers ADD CONSTRAINT fk_customers_home_branch_id FOREIGN KEY (home_branch_id) REFERENCES branches(branch_id);
ALTER TABLE accounts ADD CONSTRAINT fk_accounts_customer_id FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE accounts ADD CONSTRAINT fk_accounts_branch_id FOREIGN KEY (branch_id) REFERENCES branches(branch_id);
ALTER TABLE account_holders ADD CONSTRAINT fk_account_holders_account_id FOREIGN KEY (account_id) REFERENCES accounts(account_id);
ALTER TABLE account_holders ADD CONSTRAINT fk_account_holders_customer_id FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE transactions ADD CONSTRAINT fk_transactions_account_id FOREIGN KEY (account_id) REFERENCES accounts(account_id);
ALTER TABLE transactions ADD CONSTRAINT fk_transactions_customer_id FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE transactions ADD CONSTRAINT fk_transactions_merchant_id FOREIGN KEY (merchant_id) REFERENCES merchants(merchant_id);
ALTER TABLE transactions ADD CONSTRAINT fk_transactions_branch_id FOREIGN KEY (branch_id) REFERENCES branches(branch_id);
ALTER TABLE transactions ADD CONSTRAINT fk_transactions_loan_id FOREIGN KEY (loan_id) REFERENCES loans(loan_id);
ALTER TABLE transactions ADD CONSTRAINT fk_transactions_card_id FOREIGN KEY (card_id) REFERENCES credit_cards(card_id);
ALTER TABLE loans ADD CONSTRAINT fk_loans_customer_id FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE loans ADD CONSTRAINT fk_loans_co_applicant_customer_id FOREIGN KEY (co_applicant_customer_id) REFERENCES customers(customer_id);
ALTER TABLE loans ADD CONSTRAINT fk_loans_branch_id FOREIGN KEY (branch_id) REFERENCES branches(branch_id);
ALTER TABLE loans ADD CONSTRAINT fk_loans_loan_officer_id FOREIGN KEY (loan_officer_id) REFERENCES employees(employee_id);
ALTER TABLE loans ADD CONSTRAINT fk_loans_repayment_account_id FOREIGN KEY (repayment_account_id) REFERENCES accounts(account_id);
ALTER TABLE credit_cards ADD CONSTRAINT fk_credit_cards_customer_id FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE credit_cards ADD CONSTRAINT fk_credit_cards_account_id FOREIGN KEY (account_id) REFERENCES accounts(account_id);
ALTER TABLE credit_cards ADD CONSTRAINT fk_credit_cards_primary_card_id FOREIGN KEY (primary_card_id) REFERENCES credit_cards(card_id);
ALTER TABLE complaints ADD CONSTRAINT fk_complaints_customer_id FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE complaints ADD CONSTRAINT fk_complaints_account_id FOREIGN KEY (account_id) REFERENCES accounts(account_id);
ALTER TABLE complaints ADD CONSTRAINT fk_complaints_card_id FOREIGN KEY (card_id) REFERENCES credit_cards(card_id);
ALTER TABLE complaints ADD CONSTRAINT fk_complaints_loan_id FOREIGN KEY (loan_id) REFERENCES loans(loan_id);
ALTER TABLE complaints ADD CONSTRAINT fk_complaints_transaction_id FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id);
ALTER TABLE complaints ADD CONSTRAINT fk_complaints_branch_id FOREIGN KEY (branch_id) REFERENCES branches(branch_id);

-- Row-count check
SELECT 'branches' AS table_name, COUNT(*) AS loaded_rows FROM branches
UNION ALL
SELECT 'employees' AS table_name, COUNT(*) AS loaded_rows FROM employees
UNION ALL
SELECT 'merchants' AS table_name, COUNT(*) AS loaded_rows FROM merchants
UNION ALL
SELECT 'customers' AS table_name, COUNT(*) AS loaded_rows FROM customers
UNION ALL
SELECT 'accounts' AS table_name, COUNT(*) AS loaded_rows FROM accounts
UNION ALL
SELECT 'account_holders' AS table_name, COUNT(*) AS loaded_rows FROM account_holders
UNION ALL
SELECT 'loans' AS table_name, COUNT(*) AS loaded_rows FROM loans
UNION ALL
SELECT 'credit_cards' AS table_name, COUNT(*) AS loaded_rows FROM credit_cards
UNION ALL
SELECT 'transactions' AS table_name, COUNT(*) AS loaded_rows FROM transactions
UNION ALL
SELECT 'complaints' AS table_name, COUNT(*) AS loaded_rows FROM complaints;
