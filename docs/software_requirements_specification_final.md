# Overview

This document is the Software Requirements Specification (SRS) for AutoPlex Motors, a dealership management system covering master data (customers, employees, vendors), vehicle and parts inventory, banking (bank accounts, internal transaction ledger, simulated bank statements, transfers), sales invoicing, and accounts receivable through Phase 5. It converts the 18 incremental user stories (plus Story 13.1) into testable "shall" requirements and groups them by feature (for example, everything about the customer form sits under one "Customer Management" feature).


**How to read it:** features are numbered in delivery order; each requirement has an ID (`FR-` functional, `NFR-` non-functional) and ends with the user story it came from in brackets, e.g. *[S8]* = Story 8. Requirements under a feature may rely on earlier features only, matching the story dependency order. Markdown does not render nested numbering (1.1, 1.2) well, so the ID is the reliable way to refer to a requirement.

# Functional Requirements

1. **Customer Management** (Customer form and list)
    1. FR-CUS-01: The system shall allow a salesperson to create, edit, and view customer records containing a name, phone number, email address, street address, city, state, and ZIP code. *[S1]*
    2. FR-CUS-02: The system shall require first name and last name. *[S1]*
    3. FR-CUS-03: The system shall validate that email is in a valid format when provided. *[S1]*
    4. FR-CUS-04: The system shall create new customers with status Active and allow them to be set Active or Inactive. *[S1]*
    5. FR-CUS-05: The system shall support searching customers. *[S1]*
    6. FR-CUS-06: The system shall not allow Inactive customers to be selected on new invoices. *[S1]*
    7. FR-CUS-07: The system shall show balance and totalPurchases as read-only fields defaulting to 0. *[S1]*
    8. FR-CUS-08: The system shall set customer balance to the sum of that customer's open AR balances, and totalPurchases to the sum of posted, non-cancelled invoice totals. *[S18]*
    9. FR-CUS-09: The system shall update both values on invoice posting, payment, and cancellation, and shall never show a negative balance. *[S18]*
2. **Employee Management** (Employee form)
    1. FR-EMP-01: The system shall let an administrator create, edit, and view employees with name, department, job, salary, bonus, commission rate, hire date, and status. *[S2]*
    2. FR-EMP-02: The system shall allow an employee to be flagged as a salesperson. *[S2]*
    3. FR-EMP-03: The system shall require first name and last name. *[S2]*
    4. FR-EMP-04: The system shall reject negative salary or bonus. *[S2]*
    5. FR-EMP-05: The system shall require commission rate to be between 0 and 100 percent. *[S2]*
    6. FR-EMP-06: The system shall not allow Inactive employees to be assigned to new invoices. *[S2]*
3. **Vendor Management** (Vendor form and list)
    1. FR-VEN-01: The system shall let a purchasing officer create, edit, view, and search vendors with name, contact, phone, email, address, type, and status. *[S3]*
    2. FR-VEN-02: The system shall require vendor name. *[S3]*
    3. FR-VEN-03: The system shall restrict vendor type to Vehicle, Parts, or Service. *[S3]*
    4. FR-VEN-04: The system shall allow vendors to be set Active or Inactive and shall not allow Inactive vendors on new purchases. *[S3]*
    5. FR-VEN-05: The system shall show vendor balance and totalPurchases as read-only fields defaulting to 0. *[S3]*
4. **Vehicle Purchase Form** (adding a vehicle to inventory)
    1. FR-VEH-01: The system shall let a purchasing officer select a vendor and enter VIN, make, model, year, color, purchase date, warehouse, intended selling price, purchase price, and additional costs. *[S4]*
    2. FR-VEH-02: The system shall require a vendor and a unique VIN. *[S4]*
    3. FR-VEH-03: The system shall require purchase price greater than zero and reject negative additional costs or intended selling price. *[S4]*
    4. FR-VEH-04: The system shall calculate Total Vehicle Cost = Purchase Price + Additional Costs. *[S4]*
    5. FR-VEH-05: The system shall save new vehicles with status Available. *[S4]*
5. **Vehicle Inventory List**
    1. FR-INV-01: The system shall list all vehicles with vendor, cost, selling price, and one current status each. *[S5]*
    2. FR-INV-02: The system shall support searching by VIN, make, or model and filtering by status, with both working together. *[S5]*
    3. FR-INV-03: The system shall show Gross Profit = Selling Price − Total Vehicle Cost and Gross Margin % = Gross Profit ÷ Selling Price × 100, using total cost rather than purchase price. *[S5]*
    4. FR-INV-04: The system shall show margin as unavailable when selling price is zero. *[S5]*
6. **Parts Inventory Form and List**
    1. FR-PRT-01: The system shall let a parts inventory manager create and edit parts with part number, name, category, vendor, cost price, selling price, quantity, reorder level, and warehouse. *[S6]*
    2. FR-PRT-02: The system shall require a unique part number and a vendor. *[S6]*
    3. FR-PRT-03: The system shall reject negative prices or quantity. *[S6]*
    4. FR-PRT-04: The system shall flag a part as low stock when quantity is at or below its reorder level. *[S6]*
    5. FR-PRT-05: The system shall show inventory value as quantity × cost price. *[S6]*
    6. FR-PRT-06: The system shall allow quantity to be edited manually until part sale or usage records exist. *[S6]*
7. **Bank and Bank Account Form**
    1. FR-BNK-01: The system shall let an accountant create and maintain banks and add accounts under each (name, account number, routing number, type, opening balance, status). *[S7]*
    2. FR-BNK-02: The system shall require each account to belong to a bank and require account name and type. *[S7]*
    3. FR-BNK-03: The system shall reject a negative opening balance and start book balance equal to it. *[S7]*
    4. FR-BNK-04: The system shall show each account's current book balance and mask account numbers in lists. *[S7]*
    5. FR-BNK-05: The system shall save Inactive accounts but prevent their use in transactions, receipts, or transfers. *[S7]*
    6. FR-BNK-06: The system shall include Cash on hand as an account type, so cash receipts and payments also have an account. *[S7]*
8. **Internal Transaction Ledger**
    1. FR-LED-01: The system shall record each bank movement as an internal Transaction. *[S8]*
    2. FR-LED-02: The system shall set direction to in or out, with amount greater than zero. *[S8]*
    3. FR-LED-03: The system shall link each Transaction to one active bank account and record its source type and source number. *[S8]*
    4. FR-LED-04: The system shall increase book balance for a posted incoming Transaction and decrease it for a posted outgoing Transaction. *[S8]*
    5. FR-LED-05: The system shall reject an outgoing Transaction that exceeds the account's book balance. *[S8]*
    6. FR-LED-06: The system shall exclude Draft Transactions from balances and prevent posted Transactions from being edited or deleted. *[S8]*
    7. FR-LED-07: The system shall filter the ledger by account, direction, and date. *[S8]*
9. **Bank Statement (Simulated)**
    1. FR-STM-01: The system shall create a corresponding simulated statement line with status Cleared for each posted Transaction. *[S9]*
    2. FR-STM-02: The system shall set a deposit for incoming and a withdrawal for outgoing Transactions, never both. *[S9]*
    3. FR-STM-03: The system shall create these lines as Matched and store the Transaction ID. *[S9]*
    4. FR-STM-04: The system shall calculate New Running Balance = Previous Running Balance + Deposit − Withdrawal, in statement-date order. *[S9]*
    5. FR-STM-05: The system shall filter the statement list by account, month, and type. *[S9]*
10. **Bank Transfer Form**
    1. FR-TRF-01: The system shall let an accountant move money between two different, active AutoPlex bank accounts. *[S10]*
    2. FR-TRF-02: The system shall require amount greater than zero and not above the source balance. *[S10]*
    3. FR-TRF-03: The system shall create one outgoing and one incoming Transaction for a transfer, use the same transfer reference for both, and update the source and destination account balances. *[S10]*
    4. FR-TRF-04: The system shall create a separate statement line for each side of the transfer. *[S10]*
11. **Sales Invoice Form** (draft creation)
    1. FR-SIN-01: The system shall let a salesperson select an existing customer, an Available vehicle, and a responsible salesperson. *[S11]*
    2. FR-SIN-02: The system shall display the selected vehicle's VIN, make and model, selling price, and inventory cost. *[S11]*
    3. FR-SIN-03: The system shall accept sale price, discount, tax, fees, invoice date, and due date. *[S11]*
    4. FR-SIN-04: The system shall require customer, salesperson, vehicle, invoice date, and sale price. *[S11]*
    5. FR-SIN-05: The system shall reject a discount greater than the sale price and an invoice total of zero or less. *[S11]*
    6. FR-SIN-06: The system shall calculate Invoice Total = Sale Price + Tax + Fees − Discount. *[S11]*
    7. FR-SIN-07: The system shall save the invoice as Draft with paid = 0 and balance = total, without changing the vehicle. *[S11]*
    8. FR-SIN-08: The system shall assign each invoice a unique number. *[S11]*
12. **Sales Invoice Posting**
    1. FR-POS-01: The system shall allow only Draft invoices to be posted, after the user confirms. *[S12]*
    2. FR-POS-02: The system shall re-run validation at posting and show errors before saving. *[S12]*
    3. FR-POS-03: The system shall, on posting, set the vehicle to Sold and store the invoice ID on the vehicle. *[S12]*
    4. FR-POS-04: The system shall remove Sold vehicles from the available-vehicle selector. *[S12]*
    5. FR-POS-05: The system shall prevent posted invoices from being edited or deleted, and shall start them as Unpaid. *[S12]*
13. **Sales Invoice List and Cancellation**
    1. FR-SIL-01: The system shall list, search (number, customer, VIN, status), filter by date, and open invoices. *[S13]*
    2. FR-SIL-02: The system shall let a user cancel a posted invoice only with a required reason. *[S13]*
    3. FR-SIL-03: The system shall allow cancellation only when paid = 0. *[S13]*
    4. FR-SIL-04: The system shall set a cancelled invoice to Cancelled and its vehicle back to Available, and keep it visible in the list. *[S13]*
14. **Customer Sales Invoices** (`GET /SalesInvoice/GetSalesInvoiceByCustomer?customerId=`)
    1. FR-CSI-01: The system shall return all sales invoices for the given customer with HTTP 200. *[S13.1]*
    2. FR-CSI-02: The system shall return 200 with an empty list, not 404 or an error, for a customer with no invoices or an unknown customerId. *[S13.1]*
    3. FR-CSI-03: The system shall order results by invoice date, newest first, then by invoice number. *[S13.1]*
    4. FR-CSI-04: The system shall return Invoice_Number, Invoice_Date, Vehicle, Salesperson, Amount, Paid, and Payment_Status for each invoice. *[S13.1]*
    5. FR-CSI-05: The system shall treat this request as read-only, writing or changing no data. *[S13.1]*
15. **Customer Payment Condition** (on the posted invoice)
    1. FR-PAY-01: The system shall let the user record paid in full, paid partially, or credit sale, with amount received, method, reference, and the bank account the money goes into. *[S14]*
    2. FR-PAY-02: The system shall restrict method to Cash, Card, Transfer, or Check. *[S14]*
    3. FR-PAY-03: The system shall reject an amount received that is negative or exceeds the invoice total. *[S14]*
    4. FR-PAY-04: For paid in full, the system shall set paid = total, balance = 0, status Paid, create one Bank Receipt, and create no AR record. *[S14]*
    5. FR-PAY-05: For partial payment, the system shall set balance = total − paid, status Partial, create one Bank Receipt, and create an AR record. *[S14]*
    6. FR-PAY-06: For credit sale, the system shall set paid = 0, status Unpaid, create an AR record, and create no Bank Receipt. *[S14]*
    7. FR-PAY-07: The system shall link each Bank Receipt to the Sales Invoice and, when one exists, the AR Invoice, and keep AR amount, paid, and balance matching the invoice. *[S14]*
    8. FR-PAY-08: The system shall require an active bank account whenever an amount is received. *[S14]*
    9. FR-PAY-09: The system shall save the invoice, AR, Bank Receipt, Transaction, statement line, and book balance together. *[S14]*
16. **Record Customer Payment Form** (later payments)
    1. FR-RCP-01: The system shall let an AR clerk select an open AR invoice and enter date, amount, method, reference, and bank account. *[S15]*
    2. FR-RCP-02: The system shall require amount greater than zero and not above the AR balance. *[S15]*
    3. FR-RCP-03: The system shall create a separate Bank Receipt, with its own Transaction and statement line, per payment and never overwrite earlier receipts. *[S15]*
    4. FR-RCP-04: The system shall update AR and invoice paid, balance, and status together (Paid on full, Partial otherwise). *[S15]*
    5. FR-RCP-05: The system shall require an active bank account and increase its book balance. *[S15]*
    6. FR-RCP-06: The system shall show payment history on the invoice. *[S15]*
17. **Other Receipt Form** (not linked to AR)
    1. FR-RCT-01: The system shall let an AR clerk record money received from another payer that is not linked to an invoice. *[S16]*
    2. FR-RCT-02: The system shall require payer, date, amount greater than zero, method, active bank account, and description. *[S16]*
    3. FR-RCT-03: The system shall not change any customer, invoice, or AR balance for such a receipt. *[S16]*
    4. FR-RCT-04: The system shall create one Transaction and one statement line and increase the book balance. *[S16]*
    5. FR-RCT-05: The system shall keep each receipt separate and never overwrite earlier receipts. *[S16]*
18. **Accounts Receivable List and Aging**
    1. FR-ARL-01: The system shall show customer, invoice, due date, amount, paid, balance, days overdue, and status. *[S17]*
    2. FR-ARL-02: The system shall calculate days overdue as as-of date minus due date, never below zero. *[S17]*
    3. FR-ARL-03: The system shall show Overdue for an open AR past its due date. *[S17]*
    4. FR-ARL-04: The system shall filter by status and customer. *[S17]*

# Non-Functional Requirements

1. **Reliability and transaction integrity**
    1. NFR-REL-01: A multi-record posting shall either save all related records and balance changes or save none of them; partial postings shall not remain. *[Rules]*
    2. NFR-REL-02: When multiple users attempt to post invoices for the same vehicle concurrently, exactly one attempt shall succeed. *[S12]*
    3. NFR-REL-03: AR and sales invoice paid, balance, and status values shall remain consistent after each receipt is posted. *[S14, S15]*
2. **Accuracy and data integrity**
    1. NFR-DAT-01: Monetary values and calculations shall use decimal arithmetic and be rounded to the applicable currency precision. *[Rules]*
    2. NFR-DAT-02: For every bank account, book balance shall equal opening balance plus posted incoming Transactions minus posted outgoing Transactions. *[S8]*
    3. NFR-DAT-03: Each posted Transaction shall have exactly one corresponding statement line, created in the same save. *[S9]*
3. **Auditability**
    1. NFR-AUD-01: Records shall retain their creation date, creating user, reference, and current status. *[Rules]*
    2. NFR-AUD-02: Each Transaction shall identify its source type and source number. *[S8]*
    3. NFR-AUD-03: A cancelled invoice shall retain its cancellation reason, and the original invoice shall remain visible. *[S13]*
4. **Security and privacy**
    1. NFR-SEC-01: Bank account list views shall never display a complete account number; account numbers shall be masked. *[S7]*
5. **Usability**
    1. NFR-USE-01: When multiple search or filter criteria are selected, each returned list item shall satisfy all selected criteria. *[S5, S13, S17]*
    2. NFR-USE-02: Lists shall display one current status per record, and vehicle margin shall be shown as unavailable when it cannot be calculated rather than as an error. *[S5]*
