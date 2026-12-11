-- =====================================================================
-- AutoPlex Motors — seed data, aligned to CreateDB.sql (DDL v3)
-- Run after CreateDB.sql on an empty database.
--
-- Changes from the original seed file:
--   * Table names match the DDL (bank_transaction -> "transaction",
--     bank_statement -> bank_statement_line, vehicle_inventory -> vehicle,
--     bills -> ap_bill, sales_invoices -> sales_invoice,
--     accounts_receivable -> ar_invoice, payments -> bank_payment,
--     bank_receipts -> bank_receipt, parts -> part, customers -> customer,
--     employees -> employee).
--   * bank_account columns mapped: vendor_id -> bank_id,
--     account_type -> type, gl_account -> routing, balance -> book_balance,
--     credit_limit -> opening_balance, created_at -> opening_date.
--   * New bank rows (1..3) added, because bank_account.bank_id is a FK.
--   * created_at omitted everywhere (all values were NULL and the column is
--     NOT NULL DEFAULT CURRENT_TIMESTAMP).
--   * vehicle <-> sales_invoice cycle: vehicles are inserted with
--     invoice_id NULL, then linked by UPDATE once the invoices exist.
--   * Identity sequences are moved past the explicit ids at the end.
--
-- Dates (so the C# app no longer shows 0001-01-01 for NULL dates):
--   * Every date column has a value; all business dates are in 2024.
--   * Receipts, payments and statement lines share their transaction's date.
--   * Sales invoices are dated after the vehicle purchase; receipts after
--     the invoice; AR invoices share the sales invoice's date and due date.
--   * ar_invoice.days / ap_bill.days = days past due as of 2024-04-21
--     (0 when paid or not yet due).
--   * Vehicles 12-22 added: 11 unsold copies with new VINs, status Available.
-- =====================================================================

BEGIN;

-- ---------------------------------------------------------------------
-- bank (new: required by bank_account.bank_id)
-- Names inferred from the routing numbers and transaction parties.
-- ---------------------------------------------------------------------
INSERT INTO public.bank (id, name)
VALUES
(1, 'Chase Bank'),
(2, 'Bank of America'),
(3, 'Cash Drawer');

-- ---------------------------------------------------------------------
-- bank_account
-- ---------------------------------------------------------------------
INSERT INTO public.bank_account
(
    id,
    bank_id,
    name,
    account_number,
    type,
    routing,
    book_balance,
    status,
    opening_balance,
    opening_date
)
VALUES
(1,    1, 'Operating Checking', '****4521',       'Checking',     '21000021', 452325,  'Active', 250000, '2024-03-01'),
(2,    1, 'Payroll Account',    '****7832',       'Payroll',      '21000021', 97750,   'Active', 85000,  '2024-03-01'),
(3,    1, 'Business Savings',   '****1149',       'Savings',      '21000021', 151268,  'Active', 150000, '2024-03-01'),
(4,    2, 'Floor Plan Account', '****9034',       'Checking',     '26009593', 369200,  'Active', 412000, '2024-03-01'),
(5,    2, 'Tax Reserve',        '****3367',       'Savings',      '26009593', 86000,   'Active', 78500,  '2024-03-01'),
(6,    3, 'Cash on Hand',       'CASH-DRAWER-01', 'Cash on hand', NULL,       12002,   'Active', 10000,  '2024-03-01'),
(6238, 1, 'Savings Account 2',  '12523624',       'Savings',      '526354',   4950000, 'active', 0,      '2024-04-01');

-- ---------------------------------------------------------------------
-- vendor
-- ---------------------------------------------------------------------
INSERT INTO public.vendor
(
    id,
    name,
    contact,
    phone,
    email,
    address,
    type,
    balance,
    total_purchases,
    status
)
VALUES
(1, 'ABC Auto Auction', 'Mark Reynolds', '(800) 555-0101', 'sales@abcauto.com', '500 Auction Blvd, Dallas TX', 'Vehicles', 0.00, 1240000.00, 'Active'),
(2, 'Toyota Motor Sales USA', 'Linda Park', '(800) 555-0200', 'fleet@toyota.com', '19001 S Western Ave, Torrance CA', 'Vehicles', 0.00, 820000.00, 'Active'),
(3, 'Honda Auto Parts', 'Sam Nguyen', '(800) 555-0312', 'parts@honda.com', '700 Parts Ave, Columbus OH', 'Parts', 12400.00, 84200.00, 'Active'),
(4, 'AutoNation Wholesale', 'Gary Foster', '(888) 555-0450', 'wholesale@autonation.com', '200 Commerce Dr, Fort Lauderdale FL', 'Vehicles', 148600.00, 640000.00, 'Active'),
(5, 'NAPA Auto Parts', 'Carol Wright', '(800) 555-0627', 'orders@napa.com', '3850 Industrial Way, Atlanta GA', 'Parts', 8200.00, 42800.00, 'Active'),
(6, 'Manheim Auto Auction', 'Tom Bradley', '(800) 555-0741', 'dealers@manheim.com', '640 Auction Pkwy, Atlanta GA', 'Vehicles', 0.00, 520000.00, 'Active');

-- ---------------------------------------------------------------------
-- part
-- ---------------------------------------------------------------------
INSERT INTO public.part
(
    id,
    part_number,
    name,
    category,
    vendor_id,
    cost_price,
    sell_price,
    quantity,
    reorder_level,
    warehouse
)
VALUES
(1, 'TOY-OIL-5W30', 'Toyota 5W-30 Synthetic Oil (qt)', 'Fluids', 2, 6.50, 12.99, 144, 48, 'WH-SVC'),
(2, 'HON-BRKPD-F', 'Honda Front Brake Pads Set', 'Brakes', 3, 28.00, 64.99, 24, 8, 'WH-SVC'),
(3, 'NAPA-AIRFLT', 'Universal Air Filter', 'Engine', 5, 12.00, 29.99, 36, 12, 'WH-SVC'),
(4, 'TOY-SPKPLG', 'Toyota Iridium Spark Plug', 'Engine', 2, 8.50, 18.99, 96, 24, 'WH-SVC'),
(5, 'NAPA-BATT-24F', '24F Battery 600 CCA', 'Electrical', 5, 85.00, 169.99, 12, 4, 'WH-SVC');

-- ---------------------------------------------------------------------
-- customer
-- ---------------------------------------------------------------------
INSERT INTO public.customer
(
    id,
    first_name,
    last_name,
    phone,
    email,
    address,
    city,
    state,
    zip,
    balance,
    total_purchases,
    status
)
VALUES
(1, 'John', 'Smith', '(214) 555-0201', 'john.smith@email.com', '4521 Oak Lane', 'Dallas', 'TX', '75201', 39590, 186306, 'Active'),
(2, 'Sarah', 'Johnson', '(214) 555-0342', 'sarah.j@email.com', '892 Elm Street', 'Plano', 'TX', '75023', 71523, 124710, 'Active'),
(3, 'Michael', 'Davis', '(972) 555-0189', 'mdavis@email.com', '17 Birch Court', 'Irving', 'TX', '75063', 39470, 69518, 'Active'),
(4, 'Emily', 'Wilson', '(469) 555-0421', 'ewilson@email.com', '3301 Maple Drive', 'Garland', 'TX', '75041', 0, 76734, 'Active'),
(5, 'Robert', 'Martinez', '(214) 555-0563', 'rmartinez@email.com', '8810 Pine Ave', 'Dallas', 'TX', '75208', 31434, 63213, 'Active'),
(6, 'Jennifer', 'Brown', '(972) 555-0784', 'jbrown@email.com', '2240 Cedar Blvd', 'Richardson', 'TX', '75080', 47668, 50379, 'Active'),
(7, 'David', 'Taylor', '(214) 555-0295', 'dtaylor@email.com', '965 Walnut St', 'Mesquite', 'TX', '75150', 38179, 58069, 'Active'),
(8, 'Lisa', 'Anderson', '(469) 555-0638', 'landerson@email.com', '7741 Spruce Way', 'Frisco', 'TX', '75034', 63636, 64836, 'Active');

-- ---------------------------------------------------------------------
-- employee
-- ---------------------------------------------------------------------
INSERT INTO public.employee
(
    id,
    first_name,
    last_name,
    department,
    job,
    salary,
    bonus,
    commission,
    status,
    hire_date
)
VALUES
(1, 'James', 'Harrison', 'Management', 'General Manager', 9500, 2000, 0, 'Active', '2018-04-02'),
(2, 'Patricia', 'Chen', 'Accounting', 'CFO', 8500, 1500, 0, 'Active', '2018-09-17'),
(3, 'Derek', 'Sullivan', 'Accounting', 'Accountant', 5200, 800, 0, 'Active', '2020-06-01'),
(4, 'Nancy', 'Kim', 'Administration', 'Office Manager', 4800, 500, 0, 'Active', '2019-01-14'),
(5, 'Marcus', 'Webb', 'Sales', 'Sales Representative', 3200, 400, 1.5, 'Active', '2021-03-08'),
(6, 'Angela', 'Torres', 'Sales', 'Sales Representative', 3200, 400, 1.5, 'Active', '2022-08-15'),
(7, 'Brandon', 'Hayes', 'Service', 'Lead Mechanic', 4600, 600, 0, 'Active', '2019-05-06'),
(8, 'Melissa', 'Price', 'Service', 'Service Advisor', 3800, 400, 0, 'Active', '2023-02-13');

-- ---------------------------------------------------------------------
-- "transaction"
-- ---------------------------------------------------------------------
INSERT INTO public."transaction"
(
    id,
    bank_account_id,
    type,
    direction,
    number,
    date,
    party,
    amount,
    status,
    description,
    reverses_transaction_id,
    reversal_reason,
    transfer_reference,
    created_by,
    source_number
)
VALUES
(1, 1, 'Bank Receipt', 'in', 'BR-2024-0001', '2024-03-01', 'John Smith', 28314, 'Posted', 'Full payment for SI-0001', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-847291'),
(2, 1, 'Bank Receipt', 'in', 'BR-2024-0002', '2024-03-08', 'Michael Davis', 29758, 'Posted', 'Full payment for SI-0002', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-193582'),
(3, 1, 'Bank Receipt', 'in', 'BR-2024-0003', '2024-03-18', 'Robert Martinez', 12000, 'Posted', 'Partial payment for SI-0003', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-625814'),
(4, 1, 'Bank Receipt', 'in', 'BR-2024-0004', '2024-03-17', 'Sarah Johnson', 51182, 'Posted', 'Full payment for SI-0004', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-471903'),
(5, 1, 'Bank Receipt', 'in', 'BR-2024-0005', '2024-03-16', 'Jennifer Brown', 750, 'Posted', 'Partial payment for SVC-0042', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-938126'),
(6, 1, 'Bank Receipt', 'in', 'BR-2024-0006', '2024-03-19', 'Lisa Anderson', 39870, 'Reversed', 'Payment for subsequently cancelled SI-0007', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-284759'),
(7, 1, 'Reversal', 'out', 'RF-2024-0001', '2024-03-21', 'Lisa Anderson', 39870, 'Posted', 'Full refund for cancelled SI-0007', 6, 'Invoice SI-0007 cancelled: customer financing rescinded; full refund issued.', NULL, 'dsullivan', 'TXN-2026-716435'),
(8, 1, 'Bank Payment', 'out', 'BP-2024-0001', '2024-03-05', 'ABC Auto Auction', 84000, 'Posted', 'Payment of BILL-0018', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-359821'),
(9, 1, 'Transfer', 'out', 'TRF-2024-0001-OUT', '2024-03-22', 'AutoPlex Motors Inc.', 50000, 'Posted', 'Fund payroll account', NULL, NULL, 'TRF-2024-0001', 'dsullivan', 'TXN-2026-562947'),
(10, 2, 'Transfer', 'in', 'TRF-2024-0001-IN', '2024-03-22', 'AutoPlex Motors Inc.', 50000, 'Posted', 'Payroll account funding', NULL, NULL, 'TRF-2024-0001', 'dsullivan', 'TXN-2026-814263'),
(11, 2, 'Payroll', 'out', 'PAY-2024-0005', '2024-03-22', 'AutoPlex Employees', 38450, 'Posted', 'Biweekly payroll', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-927451'),
(12, 3, 'Bank Interest', 'in', 'INT-2024-0003', '2024-03-31', 'Chase Bank', 625, 'Posted', 'March savings interest', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-146738'),
(13, 4, 'Bank Payment', 'out', 'FP-2024-0018', '2024-03-07', 'ABC Auto Auction', 42800, 'Posted', 'Floor plan payoff for CAR009', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-693215'),
(14, 1, 'Transfer', 'out', 'TRF-2024-0002-OUT', '2024-03-25', 'AutoPlex Motors Inc.', 15000, 'Posted', 'Fund tax reserve account', NULL, NULL, 'TRF-2024-0002', 'dsullivan', 'TXN-2026-375862'),
(15, 5, 'Transfer', 'in', 'TRF-2024-0002-IN', '2024-03-25', 'AutoPlex Motors Inc.', 15000, 'Posted', 'Tax reserve funding', NULL, NULL, 'TRF-2024-0002', 'dsullivan', 'TXN-2026-581429'),
(16, 5, 'Bank Payment', 'out', 'TAX-2024-Q1', '2024-03-28', 'Texas Comptroller', 7500, 'Posted', 'Quarterly sales tax remittance', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-239674'),
(17, 1, 'Bank Charge', 'out', 'FEE-2024-0003', '2024-03-31', 'Chase Bank', 125, 'Posted', 'Monthly account service charge', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-754193'),
(18, 6, 'Bank Receipt', 'in', 'CR-2024-0001', '2024-03-11', 'Walk-in Customer', 2500, 'Posted', 'Miscellaneous cash receipt', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-418526'),
(19, 6, 'Bank Payment', 'out', 'CP-2024-0001', '2024-03-13', 'Office Supply Store', 500, 'Posted', 'Petty cash office supplies', NULL, NULL, NULL, 'dsullivan', 'TXN-2026-862357'),
(799, 3, 'Transfer', 'out', 'TXN-2026-000799', '2024-04-02', 'Operating Checking', 100, 'posted', 'API swagger transfer', NULL, NULL, 'TRF-2026-000799', 'system', 'TRF-2026-000799'),
(800, 1, 'Transfer', 'in', 'TXN-2026-000800', '2024-04-02', 'Business Savings', 100, 'posted', 'API swagger transfer', NULL, NULL, 'TRF-2026-000799', 'system', 'TRF-2026-000799'),
(1384, 1, 'BankReceipt', 'in', 'TXN-2026-001384', '2024-04-03', NULL, 200, 'posted', 'Payment received for sales invoice DRAFT-001', NULL, NULL, NULL, 'system', 'DRAFT-001'),
(1385, 1, 'BankReceipt', 'in', 'TXN-2026-001385', '2024-04-03', NULL, 36954, 'posted', 'Payment received for sales invoice DRAFT-002', NULL, NULL, NULL, 'system', 'DRAFT-002'),
(1638, 1, 'BankReceipt', 'in', 'TXN-2026-001638', '2024-04-05', NULL, 250, 'posted', 'Payment received for AR invoice AR-000006', NULL, NULL, NULL, 'system', 'DRAFT-001'),
(2560, 1, 'BankReceipt', 'in', 'TXN-2026-002560', '2024-04-08', NULL, 1200, 'posted', 'Payment received for sales invoice INV-004262', NULL, NULL, NULL, 'system', 'INV-004262'),
(2561, 1, 'BankReceipt', 'in', 'TXN-2026-002561', '2024-04-10', NULL, 650, 'posted', 'Payment received for AR invoice AR-002471', NULL, NULL, NULL, 'system', 'INV-004262'),
(3282, 6238, 'Transfer', 'out', 'TXN-2026-003282', '2024-04-12', 'Operating Checking', 50000, 'posted', 'test', NULL, NULL, 'TRF-2026-003282', 'system', 'TRF-2026-003282'),
(3283, 1, 'Transfer', 'in', 'TXN-2026-003283', '2024-04-12', 'Savings Account 2', 50000, 'posted', 'test', NULL, NULL, 'TRF-2026-003282', 'system', 'TRF-2026-003282'),
(3284, 3, 'Transfer', 'out', 'TXN-2026-003284', '2024-04-15', 'Cash on Hand', 2, 'posted', NULL, NULL, NULL, 'TRF-2026-003284', 'system', 'TRF-2026-003284'),
(3285, 6, 'Transfer', 'in', 'TXN-2026-003285', '2024-04-15', 'Business Savings', 2, 'posted', NULL, NULL, NULL, 'TRF-2026-003284', 'system', 'TRF-2026-003284');

-- ---------------------------------------------------------------------
-- bank_statement_line (posted_date = its transaction's date)
-- ---------------------------------------------------------------------
INSERT INTO public.bank_statement_line
(
    id,
    transaction_id,
    bank_account_id,
    posted_date,
    bank_reference,
    description,
    party,
    type,
    adjustment_type,
    direction,
    deposit,
    withdrawal,
    running_balance,
    statement_status,
    match_status,
    source,
    notes
)
VALUES
(1, 1, 1, '2024-03-01', 'BR-2024-0001', 'Full payment for SI-0001', 'John Smith', 'BankReceipt', NULL, 'in', 28314, 0, 278314, 'Cleared', 'Matched', 'Simulated', NULL),
(2, 8, 1, '2024-03-05', 'BP-2024-0001', 'Payment of BILL-0018', 'ABC Auto Auction', 'BankPayment', NULL, 'out', 0, 84000, 194314, 'Cleared', 'Matched', 'Simulated', NULL),
(3, 2, 1, '2024-03-08', 'BR-2024-0002', 'Full payment for SI-0002', 'Michael Davis', 'BankReceipt', NULL, 'in', 29758, 0, 224072, 'Cleared', 'Matched', 'Simulated', NULL),
(4, 5, 1, '2024-03-16', 'BR-2024-0005', 'Partial payment for SVC-0042', 'Jennifer Brown', 'BankReceipt', NULL, 'in', 750, 0, 224822, 'Cleared', 'Matched', 'Simulated', NULL),
(5, 4, 1, '2024-03-17', 'BR-2024-0004', 'Full payment for SI-0004', 'Sarah Johnson', 'BankReceipt', NULL, 'in', 51182, 0, 276004, 'Cleared', 'Matched', 'Simulated', NULL),
(6, 3, 1, '2024-03-18', 'BR-2024-0003', 'Partial payment for SI-0003', 'Robert Martinez', 'BankReceipt', NULL, 'in', 12000, 0, 288004, 'Cleared', 'Matched', 'Simulated', NULL),
(7, 6, 1, '2024-03-19', 'BR-2024-0006', 'Payment for cancelled SI-0007', 'Lisa Anderson', 'BankReceipt', NULL, 'in', 39870, 0, 327874, 'Cleared', 'Matched', 'Simulated', NULL),
(8, 7, 1, '2024-03-21', 'RF-2024-0001', 'Refund for cancelled SI-0007', 'Lisa Anderson', 'Reversal', NULL, 'out', 0, 39870, 288004, 'Cleared', 'Matched', 'Simulated', NULL),
(9, 9, 1, '2024-03-22', 'TRF-2024-0001-OUT', 'Fund payroll account', 'AutoPlex Motors Inc.', 'Transfer', NULL, 'out', 0, 50000, 238004, 'Cleared', 'Matched', 'Simulated', NULL),
(10, 14, 1, '2024-03-25', 'TRF-2024-0002-OUT', 'Fund tax reserve account', 'AutoPlex Motors Inc.', 'Transfer', NULL, 'out', 0, 15000, 223004, 'Cleared', 'Matched', 'Simulated', NULL),
(11, 17, 1, '2024-03-31', 'FEE-2024-0003', 'Monthly account service charge', 'Chase Bank', 'BankCharge', 'Bank Charge', 'out', 0, 125, 222879, 'Cleared', 'Matched', 'Simulated', NULL),
(12, 10, 2, '2024-03-22', 'TRF-2024-0001-IN', 'Payroll account funding', 'AutoPlex Motors Inc.', 'Transfer', NULL, 'in', 50000, 0, 135000, 'Cleared', 'Matched', 'Simulated', NULL),
(13, 11, 2, '2024-03-22', 'PAY-2024-0005', 'Biweekly payroll', 'AutoPlex Employees', 'Payroll', NULL, 'out', 0, 38450, 96550, 'Cleared', 'Matched', 'Simulated', NULL),
(14, 12, 3, '2024-03-31', 'INT-2024-0003', 'March savings interest', 'Chase Bank', 'BankInterest', 'Interest Received', 'in', 625, 0, 150625, 'Cleared', 'Matched', 'Simulated', NULL),
(15, 13, 4, '2024-03-07', 'FP-2024-0018', 'Floor plan payoff for CAR009', 'ABC Auto Auction', 'BankPayment', NULL, 'out', 0, 42800, 369200, 'Cleared', 'Matched', 'Simulated', NULL),
(16, 15, 5, '2024-03-25', 'TRF-2024-0002-IN', 'Tax reserve funding', 'AutoPlex Motors Inc.', 'Transfer', NULL, 'in', 15000, 0, 93500, 'Cleared', 'Matched', 'Simulated', NULL),
(17, 16, 5, '2024-03-28', 'TAX-2024-Q1', 'Quarterly sales tax remittance', 'Texas Comptroller', 'BankPayment', NULL, 'out', 0, 7500, 86000, 'Cleared', 'Matched', 'Simulated', NULL),
(18, 18, 6, '2024-03-11', 'CR-2024-0001', 'Miscellaneous cash receipt', 'Walk-in Customer', 'BankReceipt', NULL, 'in', 2500, 0, 12500, 'Cleared', 'Matched', 'Simulated', NULL),
(19, 19, 6, '2024-03-13', 'CP-2024-0001', 'Petty cash office supplies', 'Office Supply Store', 'BankPayment', NULL, 'out', 0, 500, 12000, 'Cleared', 'Matched', 'Simulated', NULL),
(1015, 799, 3, '2024-04-02', NULL, 'API swagger transfer', 'Operating Checking', 'Transfer', NULL, 'out', 0, 100, 150525, 'Cleared', 'Matched', 'Simulated', NULL),
(1016, 800, 1, '2024-04-02', NULL, 'API swagger transfer', 'Business Savings', 'Transfer', NULL, 'in', 100, 0, 222979, 'Cleared', 'Matched', 'Simulated', NULL),
(1593, 1384, 1, '2024-04-03', NULL, 'Payment received for sales invoice DRAFT-001', NULL, 'BankReceipt', NULL, 'in', 200, 0, 223179, 'Cleared', 'Matched', 'Simulated', NULL),
(1594, 1385, 1, '2024-04-03', NULL, 'Payment received for sales invoice DRAFT-002', NULL, 'BankReceipt', NULL, 'in', 36954, 0, 260133, 'Cleared', 'Matched', 'Simulated', NULL),
(1829, 1638, 1, '2024-04-05', NULL, 'Payment received for AR invoice AR-000006', NULL, 'BankReceipt', NULL, 'in', 250, 0, 260383, 'Cleared', 'Matched', 'Simulated', NULL),
(2644, 2560, 1, '2024-04-08', NULL, 'Payment received for sales invoice INV-004262', NULL, 'BankReceipt', NULL, 'in', 1200, 0, 261583, 'Cleared', 'Matched', 'Simulated', NULL),
(2645, 2561, 1, '2024-04-10', NULL, 'Payment received for AR invoice AR-002471', NULL, 'BankReceipt', NULL, 'in', 650, 0, 262233, 'Cleared', 'Matched', 'Simulated', NULL),
(3260, 3282, 6238, '2024-04-12', NULL, 'test', 'Operating Checking', 'Transfer', NULL, 'out', 0, 50000, -50000, 'Cleared', 'Matched', 'Simulated', NULL),
(3261, 3283, 1, '2024-04-12', NULL, 'test', 'Savings Account 2', 'Transfer', NULL, 'in', 50000, 0, 312733, 'Cleared', 'Matched', 'Simulated', NULL),
(3262, 3284, 3, '2024-04-15', NULL, NULL, 'Cash on Hand', 'Transfer', NULL, 'out', 0, 2, 150523, 'Cleared', 'Matched', 'Simulated', NULL),
(3263, 3285, 6, '2024-04-15', NULL, NULL, 'Business Savings', 'Transfer', NULL, 'in', 2, 0, 12002, 'Cleared', 'Matched', 'Simulated', NULL);

-- ---------------------------------------------------------------------
-- vehicle
-- invoice_id is NULL here; it is set after sales_invoice is loaded,
-- because vehicle and sales_invoice reference each other.
-- Ids 12-22: unsold stock with new VINs.
-- ---------------------------------------------------------------------
INSERT INTO public.vehicle
(
    id,
    vin,
    vendor_id,
    invoice_id,
    make,
    model,
    year,
    color,
    purchase_date,
    purchase_price,
    additional_costs,
    total_cost,
    selling_price,
    warehouse,
    status,
    created_by
)
VALUES
(1, 'JTDBE32KX70021456', 1, NULL, 'Toyota', 'Camry', 2024, 'Silver', '2024-01-10', 24800, 680, 25480, 31500, 'WH-A', 'sold', 'nkim'),
(2, '1HGCR2F3XEA012847', 1, NULL, 'Honda', 'Accord', 2024, 'Midnight Blue', '2024-01-12', 26200, 520, 26720, 33800, 'WH-A', 'sold', 'nkim'),
(3, 'KNMAT2MV8GP046871', 4, NULL, 'Nissan', 'Rogue', 2024, 'Pearl White', '2024-02-05', 28400, 740, 29140, 36500, 'WH-B', 'Available', 'nkim'),
(4, '2T1BURHE4JC042183', 2, NULL, 'Toyota', 'Corolla', 2023, 'Graphite', '2024-02-08', 19900, 380, 20280, 25800, 'WH-A', 'Sold', 'nkim'),
(5, '5YFEPRAE3LP080941', 1, NULL, 'Toyota', 'Avalon', 2024, 'Champagne', '2024-01-25', 37500, 920, 38420, 47900, 'WH-B', 'Sold', 'nkim'),
(6, '1N4BL4BV5KC235029', 4, NULL, 'Nissan', 'Altima', 2024, 'Bronze', '2024-02-01', 22600, 440, 23040, 29400, 'WH-C', 'sold', 'nkim'),
(7, '19XFC1F73KE204837', 1, NULL, 'Honda', 'Civic', 2024, 'Sonic Gray', '2024-02-10', 21400, 360, 21760, 27600, 'WH-A', 'Sold', 'nkim'),
(8, '4T1BF1FK8EU355749', 2, NULL, 'Toyota', 'Camry XSE', 2024, 'Midnight Black', '2024-03-02', 30200, 680, 30880, 39800, 'WH-B', 'Sold', 'nkim'),
(9, '5TDDKRFH0FS112540', 1, NULL, 'Toyota', 'Highlander', 2024, 'Blueprint', '2024-03-07', 42800, 1100, 43900, 54900, 'WH-C', 'Sold', 'nkim'),
(10, '2HKRW2H83JH644821', 1, NULL, 'Honda', 'CR-V', 2024, 'Radiant Red', '2024-02-22', 31800, 720, 32520, 41200, 'WH-A', 'Sold', 'nkim'),
(11, '3CZRU5H57KM710284', 1, NULL, 'Honda', 'HR-V', 2022, 'Lunar Silver Metallic', '2024-02-28', 13200, 340, 13540, 16620, 'WH-B', 'Sold', 'nkim'),
(12, '4T1G11AK5RU812374', 1, NULL, 'Toyota', 'Camry', 2024, 'Silver', '2024-01-15', 24800, 680, 25480, 31500, 'WH-A', 'Available', 'nkim'),
(13, '1HGCY1F38RA057219', 1, NULL, 'Honda', 'Accord', 2024, 'Midnight Blue', '2024-01-18', 26200, 520, 26720, 33800, 'WH-A', 'Available', 'nkim'),
(14, 'JN8BT3BB2RW143865', 4, NULL, 'Nissan', 'Rogue', 2024, 'Pearl White', '2024-02-05', 28400, 740, 29140, 36500, 'WH-B', 'Available', 'nkim'),
(15, '5YFB4MDE7PP026531', 2, NULL, 'Toyota', 'Corolla', 2023, 'Graphite', '2024-02-08', 19900, 380, 20280, 25800, 'WH-A', 'Available', 'nkim'),
(16, '4T1DZ1FB6RU094182', 1, NULL, 'Toyota', 'Avalon', 2024, 'Champagne', '2024-01-22', 37500, 920, 38420, 47900, 'WH-B', 'Available', 'nkim'),
(17, '1N4BL4DV8RN318046', 4, NULL, 'Nissan', 'Altima', 2024, 'Bronze', '2024-02-12', 22600, 440, 23040, 29400, 'WH-C', 'Available', 'nkim'),
(18, '2HGFE2F59RH561730', 1, NULL, 'Honda', 'Civic', 2024, 'Sonic Gray', '2024-02-20', 21400, 360, 21760, 27600, 'WH-A', 'Available', 'nkim'),
(19, '4T1K61AK3RU275908', 2, NULL, 'Toyota', 'Camry XSE', 2024, 'Midnight Black', '2024-03-02', 30200, 680, 30880, 39800, 'WH-B', 'Available', 'nkim'),
(20, '5TDKDRBH1RS539672', 1, NULL, 'Toyota', 'Highlander', 2024, 'Blueprint', '2024-03-07', 42800, 1100, 43900, 54900, 'WH-C', 'Available', 'nkim'),
(21, '7FARS4H74RE083615', 1, NULL, 'Honda', 'CR-V', 2024, 'Radiant Red', '2024-02-26', 31800, 720, 32520, 41200, 'WH-A', 'Available', 'nkim'),
(22, '3CZRZ1H38NM729543', 1, NULL, 'Honda', 'HR-V', 2022, 'Lunar Silver Metallic', '2024-03-04', 13200, 340, 13540, 16620, 'WH-B', 'Available', 'nkim');

-- ---------------------------------------------------------------------
-- ap_bill (days = days past due as of 2024-04-21)
-- ---------------------------------------------------------------------
INSERT INTO public.ap_bill
(
    id,
    number,
    vendor_id,
    date,
    due_date,
    amount,
    paid,
    balance,
    days,
    status,
    vehicle_id,
    created_by
)
VALUES
(1, 'BILL-0012', 1, '2024-03-07', '2024-04-06', 42800, 42800, 0, 0, 'paid', 9, 'dsullivan'),
(2, 'BILL-0018', 1, '2024-03-05', '2024-04-04', 84000, 84000, 0, 0, 'paid', NULL, 'dsullivan'),
(3, 'BILL-0019', 5, '2024-03-08', '2024-03-23', 8200, 0, 8200, 29, 'unpaid', NULL, 'dsullivan'),
(4, 'BILL-0020', 3, '2024-03-12', '2024-04-26', 12400, 0, 12400, 0, 'unpaid', NULL, 'dsullivan'),
(5, 'BILL-0021', 4, '2024-03-15', '2024-05-14', 148600, 0, 148600, 0, 'unpaid', NULL, 'dsullivan');

-- ---------------------------------------------------------------------
-- sales_invoice
-- ---------------------------------------------------------------------
INSERT INTO public.sales_invoice
(
    id,
    number,
    date,
    customer_id,
    salesperson_id,
    vehicle_id,
    sale_price,
    tax,
    fees,
    discount,
    total,
    paid,
    balance,
    due_date,
    payment_status,
    lifecycle,
    cancel_reason,
    created_by
)
VALUES
(1, 'SI-0001', '2024-03-01', 1, 5, 4, 25800, 2064, 450, 0, 28314, 28314, 0, '2024-03-31', 'Paid', 'posted', NULL, 'mwebb'),
(2, 'SI-0002', '2024-03-08', 3, 6, 7, 27600, 2208, 450, 500, 29758, 29758, 0, '2024-04-07', 'Paid', 'posted', NULL, 'atorres'),
(3, 'SI-0003', '2024-03-10', 5, 5, 8, 39800, 3184, 450, 0, 43434, 12000, 31434, '2024-04-09', 'Partial', 'posted', NULL, 'mwebb'),
(4, 'SI-0004', '2024-03-12', 2, 6, 5, 47900, 3832, 450, 1000, 51182, 51182, 0, '2024-04-26', 'Paid', 'posted', NULL, 'atorres'),
(5, 'SI-0005', '2024-03-14', 7, 5, 11, 16620, 1330, 450, 0, 18400, 0, 18400, '2024-03-29', 'Overdue', 'posted', NULL, 'mwebb'),
(6, 'SVC-0042', '2024-03-15', 6, 7, NULL, 800, 0, 450, 0, 1250, 750, 500, '2024-04-29', 'Partial', 'posted', NULL, 'bhayes'),
(7, 'SI-0007', '2024-03-16', 8, 6, 3, 36500, 2920, 450, 0, 39870, 39870, 0, '2024-04-15', 'Paid', 'cancelled', 'Customer financing was rescinded; full payment refunded.', 'atorres'),
(8, 'SI-0008', '2024-03-18', 4, 5, 6, 29400, 2352, 450, 0, 32202, 0, 32202, '2024-04-08', 'Unpaid', 'cancelled', 'Duplicate deal created during financing review.', 'mwebb'),
(9, 'SI-0009', '2024-03-20', 1, 5, 9, 54900, 4392, 450, 1000, 58742, 58742, 0, '2024-05-19', 'paid', 'posted', NULL, 'mwebb'),
(10, 'SI-0010', '2024-03-22', 8, 6, 10, 41200, 3296, 450, 0, 44946, 0, 44946, '2024-04-21', 'Unpaid', 'posted', NULL, 'atorres'),
(11, 'DRAFT-001', '2024-03-25', 2, 6, 1, 31500, 2520, 450, 500, 33970, 450, 33520, '2024-04-15', 'partial', 'posted', NULL, 'atorres'),
(12, 'DRAFT-002', '2024-03-26', 4, 5, 2, 33800, 2704, 450, 0, 36954, 36954, 0, '2024-05-10', 'paid', 'posted', NULL, 'mwebb'),
(13, 'DRAFT-003', '2024-03-28', 6, 5, 1, 31500, 2520, 450, 0, 34470, 0, 34470, '2024-04-27', 'Unpaid', 'draft', NULL, 'mwebb'),
(4262, 'INV-004262', '2024-03-29', 6, 5, 6, 29400, 100, 200, 350, 29350, 1850, 27500, '2024-05-13', 'partial', 'posted', NULL, 'system');

-- Close the vehicle -> sales_invoice link now that the invoices exist.
UPDATE public.vehicle AS v
SET    invoice_id = x.invoice_id
FROM  (VALUES
        (1, 11),
        (2, 12),
        (4, 1),
        (5, 4),
        (6, 4262),
        (7, 2),
        (8, 3),
        (9, 9),
        (10, 10),
        (11, 5)
      ) AS x (vehicle_id, invoice_id)
WHERE  v.id = x.vehicle_id;

-- ---------------------------------------------------------------------
-- ar_invoice (date / due_date = the sales invoice's; days = days past
-- due as of 2024-04-21)
-- ---------------------------------------------------------------------
INSERT INTO public.ar_invoice
(
    id,
    invoice_id,
    number,
    customer,
    date,
    due_date,
    amount,
    paid,
    balance,
    days,
    status,
    created_by
)
VALUES
(1, 3, 'SI-0003', 'Robert Martinez', '2024-03-10', '2024-04-09', 43434, 12000, 31434, 12, 'Partial', 'dsullivan'),
(2, 5, 'SI-0005', 'David Taylor', '2024-03-14', '2024-03-29', 18400, 0, 18400, 23, 'Overdue', 'dsullivan'),
(3, 6, 'SVC-0042', 'Jennifer Brown', '2024-03-15', '2024-04-29', 1250, 750, 500, 0, 'Partial', 'dsullivan'),
(4, 9, 'SI-0009', 'John Smith', '2024-03-20', '2024-05-19', 58742, 58742, 0, 0, 'paid', 'dsullivan'),
(5, 10, 'SI-0010', 'Lisa Anderson', '2024-03-22', '2024-04-21', 44946, 0, 44946, 0, 'Unpaid', 'dsullivan'),
(6, 11, 'AR-000006', NULL, '2024-03-25', '2024-04-15', 33970, 450, 33520, 6, 'partial', 'system'),
(2471, 4262, 'AR-002471', NULL, '2024-03-29', '2024-05-13', 29350, 1850, 27500, 0, 'partial', 'system');

-- ---------------------------------------------------------------------
-- bank_payment (payment_date = its transaction's date)
-- ---------------------------------------------------------------------
INSERT INTO public.bank_payment
(
    id,
    transaction_id,
    bank_account_id,
    vendor_id,
    ap_bill_id,
    payment_number,
    payment_date,
    payment_method,
    reference,
    amount,
    description,
    status,
    vehicle_id,
    payee,
    payment_category,
    created_by
)
VALUES
(1, 7, 1, NULL, NULL, 'RF-2024-0001', '2024-03-21', 'Bank Transfer', 'SI-0007', 39870, 'Customer refund after invoice cancellation', 'Posted', NULL, 'Lisa Anderson', 'Customer Refund', 'dsullivan'),
(2, 8, 1, 1, 2, 'BP-2024-0001', '2024-03-05', 'ACH', 'BILL-0018', 84000, 'Vendor bill payment', 'Posted', NULL, NULL, NULL, 'dsullivan'),
(3, 11, 2, NULL, NULL, 'PAY-2024-0005', '2024-03-22', 'ACH', 'PAYROLL-2024-03B', 38450, 'Biweekly employee payroll', 'Posted', NULL, 'AutoPlex Employees', 'Payroll', 'dsullivan'),
(4, 13, 4, 1, 1, 'FP-2024-0018', '2024-03-07', 'ACH', 'CAR009', 42800, 'Floor plan vehicle payoff', 'Posted', 9, NULL, NULL, 'dsullivan'),
(5, 16, 5, NULL, NULL, 'TAX-2024-Q1', '2024-03-28', 'ACH', '2024-Q1', 7500, 'Quarterly sales tax remittance', 'Posted', NULL, 'Texas Comptroller', 'Tax Payment', 'dsullivan'),
(6, 17, 1, NULL, NULL, 'FEE-2024-0003', '2024-03-31', 'Automatic Debit', 'MARCH-FEE', 125, 'Monthly bank service charge', 'Posted', NULL, 'Chase Bank', 'Bank Charge', 'dsullivan'),
(7, 19, 6, NULL, NULL, 'CP-2024-0001', '2024-03-13', 'Cash', 'PETTY-CASH', 500, 'Petty cash office supplies', 'Posted', NULL, 'Office Supply Store', 'Office Expense', 'dsullivan');

-- ---------------------------------------------------------------------
-- bank_receipt (receipt_date = its transaction's date)
-- ---------------------------------------------------------------------
INSERT INTO public.bank_receipt
(
    id,
    transaction_id,
    bank_account_id,
    customer_id,
    ar_invoice_id,
    receipt_number,
    receipt_date,
    payment_method,
    reference,
    amount,
    description,
    status,
    sales_invoice_id,
    payer,
    created_by
)
VALUES
(1, 1, 1, 1, NULL, 'BR-2024-0001', '2024-03-01', 'Transfer', 'SI-0001', 28314, 'Full payment received at sale', 'Posted', 1, NULL, 'dsullivan'),
(2, 2, 1, 3, NULL, 'BR-2024-0002', '2024-03-08', 'Transfer', 'SI-0002', 29758, 'Full payment received at sale', 'Posted', 2, NULL, 'dsullivan'),
(3, 3, 1, 5, 1, 'BR-2024-0003', '2024-03-18', 'Transfer', 'SI-0003', 12000, 'Partial customer payment', 'Posted', 3, NULL, 'dsullivan'),
(4, 4, 1, 2, NULL, 'BR-2024-0004', '2024-03-17', 'Transfer', 'SI-0004', 51182, 'Full payment received at sale', 'Posted', 4, NULL, 'dsullivan'),
(5, 5, 1, 6, 3, 'BR-2024-0005', '2024-03-16', 'Transfer', 'SVC-0042', 750, 'Partial service invoice payment', 'Posted', 6, NULL, 'dsullivan'),
(6, 6, 1, 8, NULL, 'BR-2024-0006', '2024-03-19', 'Transfer', 'SI-0007', 39870, 'Payment later reversed after cancellation', 'Reversed', 7, NULL, 'dsullivan'),
(7, 18, 6, NULL, NULL, 'CR-2024-0001', '2024-03-11', 'Cash', 'WALK-IN', 2500, 'Miscellaneous walk-in cash receipt', 'Posted', NULL, 'Walk-in Customer', 'dsullivan'),
(8, 1384, 1, 2, 6, 'RCT-2026-000008', '2024-04-03', 'Check', 'SVC-0042', 200, NULL, 'Posted', 11, NULL, 'system'),
(9, 1385, 1, 4, NULL, 'RCT-2026-000009', '2024-04-03', 'Check', 'SVC-0042', 36954, NULL, 'Posted', 12, NULL, 'system'),
(66, 1638, 1, 2, 6, 'RCT-2026-000066', '2024-04-05', 'Check', 'AR-000006', 250, NULL, 'Posted', 11, NULL, 'system'),
(461, 2560, 1, 6, 2471, 'RCT-2026-000461', '2024-04-08', 'Check', 'INV-004262', 1200, NULL, 'Posted', 4262, NULL, 'system'),
(462, 2561, 1, 6, 2471, 'RCT-2026-000462', '2024-04-10', 'Check', 'INV-004262', 650, NULL, 'Posted', 4262, NULL, 'system');

-- ---------------------------------------------------------------------
-- Move identity sequences past the explicit ids, so the app's next
-- INSERT (without an id) does not collide with seeded rows.
-- ---------------------------------------------------------------------
SELECT setval(pg_get_serial_sequence('public.bank',                'id'), (SELECT MAX(id) FROM public.bank));
SELECT setval(pg_get_serial_sequence('public.bank_account',        'id'), (SELECT MAX(id) FROM public.bank_account));
SELECT setval(pg_get_serial_sequence('public.vendor',              'id'), (SELECT MAX(id) FROM public.vendor));
SELECT setval(pg_get_serial_sequence('public.part',                'id'), (SELECT MAX(id) FROM public.part));
SELECT setval(pg_get_serial_sequence('public.customer',            'id'), (SELECT MAX(id) FROM public.customer));
SELECT setval(pg_get_serial_sequence('public.employee',            'id'), (SELECT MAX(id) FROM public.employee));
SELECT setval(pg_get_serial_sequence('public."transaction"',       'id'), (SELECT MAX(id) FROM public."transaction"));
SELECT setval(pg_get_serial_sequence('public.bank_statement_line', 'id'), (SELECT MAX(id) FROM public.bank_statement_line));
SELECT setval(pg_get_serial_sequence('public.vehicle',             'id'), (SELECT MAX(id) FROM public.vehicle));
SELECT setval(pg_get_serial_sequence('public.ap_bill',             'id'), (SELECT MAX(id) FROM public.ap_bill));
SELECT setval(pg_get_serial_sequence('public.sales_invoice',       'id'), (SELECT MAX(id) FROM public.sales_invoice));
SELECT setval(pg_get_serial_sequence('public.ar_invoice',          'id'), (SELECT MAX(id) FROM public.ar_invoice));
SELECT setval(pg_get_serial_sequence('public.bank_payment',        'id'), (SELECT MAX(id) FROM public.bank_payment));
SELECT setval(pg_get_serial_sequence('public.bank_receipt',        'id'), (SELECT MAX(id) FROM public.bank_receipt));

COMMIT;
