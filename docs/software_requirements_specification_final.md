# Overview

This Software Requirements Specification (SRS) defines the functional and non-functional requirements for AutoPlex Motors, a dealership management system covering master data, vehicle and parts inventory, banking, sales invoicing, and accounts receivable through Phase 5. It provides a testable baseline for designing, building, and verifying the system.

# Software Requirements

This section defines what the system shall do and the quality constraints it shall meet. Functional requirements are grouped by feature and assigned sequential `FR` IDs; non-functional requirements are grouped by quality attribute and assigned sequential `NFR` IDs. Bracketed story references identify the source user story, for example *[S8]*. Requirements follow the project delivery dependencies.

## Functional Requirements

### Customer Management (Customer form and list)

| ID | Requirement |
| :-------------- | :------------ |
| FR1 | The system shall allow a salesperson to create, edit, and view customer records containing a name, phone number, email address, street address, city, state, and ZIP code. *[S1]* |
| FR2 | The system shall require first name and last name. *[S1]* |
| FR3 | The system shall validate that email is in a valid format when provided. *[S1]* |
| FR4 | The system shall create new customers with status Active and allow them to be set Active or Inactive. *[S1]* |
| FR5 | The system shall support searching customers. *[S1]* |
| FR6 | The system shall not allow Inactive customers to be selected on new invoices. *[S1]* |
| FR7 | The system shall show balance and totalPurchases as read-only fields defaulting to 0. *[S1]* |
| FR8 | The system shall set customer balance to the sum of that customer's open AR balances, and totalPurchases to the sum of posted, non-cancelled invoice totals. *[S18]* |
| FR9 | The system shall update both values on invoice posting, payment, and cancellation, and shall never show a negative balance. *[S18]* |

### Employee Management (Employee form)

| ID | Requirement |
| :-------------- | :------------ |
| FR10 | The system shall let an administrator create, edit, and view employees with name, department, job, salary, bonus, commission rate, hire date, and status. *[S2]* |
| FR11 | The system shall allow an employee to be flagged as a salesperson. *[S2]* |
| FR12 | The system shall require first name and last name. *[S2]* |
| FR13 | The system shall reject negative salary or bonus. *[S2]* |
| FR14 | The system shall require commission rate to be between 0 and 100 percent. *[S2]* |
| FR15 | The system shall not allow Inactive employees to be assigned to new invoices. *[S2]* |

### Vendor Management (Vendor form and list)

| ID | Requirement |
| :-------------- | :------------ |
| FR16 | The system shall let a purchasing officer create, edit, view, and search vendors with name, contact, phone, email, address, type, and status. *[S3]* |
| FR17 | The system shall require vendor name. *[S3]* |
| FR18 | The system shall restrict vendor type to Vehicle, Parts, or Service. *[S3]* |
| FR19 | The system shall allow vendors to be set Active or Inactive and shall not allow Inactive vendors on new purchases. *[S3]* |
| FR20 | The system shall show vendor balance and totalPurchases as read-only fields defaulting to 0. *[S3]* |

### Vehicle Purchase Form (adding a vehicle to inventory)

| ID | Requirement |
| :-------------- | :------------ |
| FR21 | The system shall let a purchasing officer select a vendor and enter VIN, make, model, year, color, purchase date, warehouse, intended selling price, purchase price, and additional costs. *[S4]* |
| FR22 | The system shall require a vendor and a unique VIN. *[S4]* |
| FR23 | The system shall require purchase price greater than zero and reject negative additional costs or intended selling price. *[S4]* |
| FR24 | The system shall calculate Total Vehicle Cost = Purchase Price + Additional Costs. *[S4]* |
| FR25 | The system shall save new vehicles with status Available. *[S4]* |

### Vehicle Inventory List

| ID | Requirement |
| :-------------- | :------------ |
| FR26 | The system shall list all vehicles with vendor, cost, selling price, and one current status each. *[S5]* |
| FR27 | The system shall support searching by VIN, make, or model and filtering by status, with both working together. *[S5]* |
| FR28 | The system shall show Gross Profit = Selling Price − Total Vehicle Cost and Gross Margin % = Gross Profit ÷ Selling Price × 100, using total cost rather than purchase price. *[S5]* |
| FR29 | The system shall show margin as unavailable when selling price is zero. *[S5]* |

### Parts Inventory Form and List

| ID | Requirement |
| :-------------- | :------------ |
| FR30 | The system shall let a parts inventory manager create and edit parts with part number, name, category, vendor, cost price, selling price, quantity, reorder level, and warehouse. *[S6]* |
| FR31 | The system shall require a unique part number and a vendor. *[S6]* |
| FR32 | The system shall reject negative prices or quantity. *[S6]* |
| FR33 | The system shall flag a part as low stock when quantity is at or below its reorder level. *[S6]* |
| FR34 | The system shall show inventory value as quantity × cost price. *[S6]* |
| FR35 | The system shall allow quantity to be edited manually until part sale or usage records exist. *[S6]* |

### Bank and Bank Account Form

| ID | Requirement |
| :-------------- | :------------ |
| FR36 | The system shall let an accountant create and maintain banks and add accounts under each (name, account number, routing number, type, opening balance, status). *[S7]* |
| FR37 | The system shall require each account to belong to a bank and require account name and type. *[S7]* |
| FR38 | The system shall reject a negative opening balance and start book balance equal to it. *[S7]* |
| FR39 | The system shall show each account's current book balance and mask account numbers in lists. *[S7]* |
| FR40 | The system shall save Inactive accounts but prevent their use in transactions, receipts, or transfers. *[S7]* |
| FR41 | The system shall include Cash on hand as an account type, so cash receipts and payments also have an account. *[S7]* |

### Internal Transaction Ledger

| ID | Requirement |
| :-------------- | :------------ |
| FR42 | The system shall record each bank movement as an internal Transaction. *[S8]* |
| FR43 | The system shall set direction to in or out, with amount greater than zero. *[S8]* |
| FR44 | The system shall link each Transaction to one active bank account and record its source type and source number. *[S8]* |
| FR45 | The system shall increase book balance for a posted incoming Transaction and decrease it for a posted outgoing Transaction. *[S8]* |
| FR46 | The system shall reject an outgoing Transaction that exceeds the account's book balance. *[S8]* |
| FR47 | The system shall exclude Draft Transactions from balances and prevent posted Transactions from being edited or deleted. *[S8]* |
| FR48 | The system shall filter the ledger by account, direction, and date. *[S8]* |

### Bank Statement (Simulated)

| ID | Requirement |
| :-------------- | :------------ |
| FR49 | The system shall create a corresponding simulated statement line with status Cleared for each posted Transaction. *[S9]* |
| FR50 | The system shall set a deposit for incoming and a withdrawal for outgoing Transactions, never both. *[S9]* |
| FR51 | The system shall create these lines as Matched and store the Transaction ID. *[S9]* |
| FR52 | The system shall calculate New Running Balance = Previous Running Balance + Deposit − Withdrawal, in statement-date order. *[S9]* |
| FR53 | The system shall filter the statement list by account, month, and type. *[S9]* |

### Bank Transfer Form

| ID | Requirement |
| :-------------- | :------------ |
| FR54 | The system shall let an accountant move money between two different, active AutoPlex bank accounts. *[S10]* |
| FR55 | The system shall require amount greater than zero and not above the source balance. *[S10]* |
| FR56 | The system shall create one outgoing and one incoming Transaction for a transfer, use the same transfer reference for both, and update the source and destination account balances. *[S10]* |
| FR57 | The system shall create a separate statement line for each side of the transfer. *[S10]* |

### Sales Invoice Form (draft creation)

| ID | Requirement |
| :-------------- | :------------ |
| FR58 | The system shall let a salesperson select an existing customer, an Available vehicle, and a responsible salesperson. *[S11]* |
| FR59 | The system shall display the selected vehicle's VIN, make and model, selling price, and inventory cost. *[S11]* |
| FR60 | The system shall accept sale price, discount, tax, fees, invoice date, and due date. *[S11]* |
| FR61 | The system shall require customer, salesperson, vehicle, invoice date, and sale price. *[S11]* |
| FR62 | The system shall reject a discount greater than the sale price and an invoice total of zero or less. *[S11]* |
| FR63 | The system shall calculate Invoice Total = Sale Price + Tax + Fees − Discount. *[S11]* |
| FR64 | The system shall save the invoice as Draft with paid = 0 and balance = total, without changing the vehicle. *[S11]* |
| FR65 | The system shall assign each invoice a unique number. *[S11]* |

### Sales Invoice Posting

| ID | Requirement |
| :-------------- | :------------ |
| FR66 | The system shall allow only Draft invoices to be posted, after the user confirms. *[S12]* |
| FR67 | The system shall re-run validation at posting and show errors before saving. *[S12]* |
| FR68 | The system shall, on posting, set the vehicle to Sold and store the invoice ID on the vehicle. *[S12]* |
| FR69 | The system shall remove Sold vehicles from the available-vehicle selector. *[S12]* |
| FR70 | The system shall prevent posted invoices from being edited or deleted, and shall start them as Unpaid. *[S12]* |

### Sales Invoice List and Cancellation

| ID | Requirement |
| :-------------- | :------------ |
| FR71 | The system shall list, search (number, customer, VIN, status), filter by date, and open invoices. *[S13]* |
| FR72 | The system shall let a user cancel a posted invoice only with a required reason. *[S13]* |
| FR73 | The system shall allow cancellation only when paid = 0. *[S13]* |
| FR74 | The system shall set a cancelled invoice to Cancelled and its vehicle back to Available, and keep it visible in the list. *[S13]* |

### Customer Sales Invoices (`GET /SalesInvoice/GetSalesInvoiceByCustomer?customerId=`)

| ID | Requirement |
| :-------------- | :------------ |
| FR75 | The system shall return all sales invoices for the given customer with HTTP 200. *[S13.1]* |
| FR76 | The system shall return 200 with an empty list, not 404 or an error, for a customer with no invoices or an unknown customerId. *[S13.1]* |
| FR77 | The system shall order results by invoice date, newest first, then by invoice number. *[S13.1]* |
| FR78 | The system shall return Invoice_Number, Invoice_Date, Vehicle, Salesperson, Amount, Paid, and Payment_Status for each invoice. *[S13.1]* |
| FR79 | The system shall treat this request as read-only, writing or changing no data. *[S13.1]* |

### Customer Payment Condition (on the posted invoice)

| ID | Requirement |
| :-------------- | :------------ |
| FR80 | The system shall let the user record paid in full, paid partially, or credit sale, with amount received, method, reference, and the bank account the money goes into. *[S14]* |
| FR81 | The system shall restrict method to Cash, Card, Transfer, or Check. *[S14]* |
| FR82 | The system shall reject an amount received that is negative or exceeds the invoice total. *[S14]* |
| FR83 | For paid in full, the system shall set paid = total, balance = 0, status Paid, create one Bank Receipt, and create no AR record. *[S14]* |
| FR84 | For partial payment, the system shall set balance = total − paid, status Partial, create one Bank Receipt, and create an AR record. *[S14]* |
| FR85 | For credit sale, the system shall set paid = 0, status Unpaid, create an AR record, and create no Bank Receipt. *[S14]* |
| FR86 | The system shall link each Bank Receipt to the Sales Invoice and, when one exists, the AR Invoice, and keep AR amount, paid, and balance matching the invoice. *[S14]* |
| FR87 | The system shall require an active bank account whenever an amount is received. *[S14]* |
| FR88 | The system shall save the invoice, AR, Bank Receipt, Transaction, statement line, and book balance together. *[S14]* |

### Record Customer Payment Form (later payments)

| ID | Requirement |
| :-------------- | :------------ |
| FR89 | The system shall let an AR clerk select an open AR invoice and enter date, amount, method, reference, and bank account. *[S15]* |
| FR90 | The system shall require amount greater than zero and not above the AR balance. *[S15]* |
| FR91 | The system shall create a separate Bank Receipt, with its own Transaction and statement line, per payment and never overwrite earlier receipts. *[S15]* |
| FR92 | The system shall update AR and invoice paid, balance, and status together (Paid on full, Partial otherwise). *[S15]* |
| FR93 | The system shall require an active bank account and increase its book balance. *[S15]* |
| FR94 | The system shall show payment history on the invoice. *[S15]* |

### Other Receipt Form (not linked to AR)

| ID | Requirement |
| :-------------- | :------------ |
| FR95 | The system shall let an AR clerk record money received from another payer that is not linked to an invoice. *[S16]* |
| FR96 | The system shall require payer, date, amount greater than zero, method, active bank account, and description. *[S16]* |
| FR97 | The system shall not change any customer, invoice, or AR balance for such a receipt. *[S16]* |
| FR98 | The system shall create one Transaction and one statement line and increase the book balance. *[S16]* |
| FR99 | The system shall keep each receipt separate and never overwrite earlier receipts. *[S16]* |

### Accounts Receivable List and Aging

| ID | Requirement |
| :-------------- | :------------ |
| FR100 | The system shall show customer, invoice, due date, amount, paid, balance, days overdue, and status. *[S17]* |
| FR101 | The system shall calculate days overdue as as-of date minus due date, never below zero. *[S17]* |
| FR102 | The system shall show Overdue for an open AR past its due date. *[S17]* |
| FR103 | The system shall filter by status and customer. *[S17]* |

## Non-Functional Requirements

### Reliability and Transaction Integrity

| ID | Requirement |
| :-------------- | :------------ |
| NFR1 | A multi-record posting shall either save all related records and balance changes or save none of them; partial postings shall not remain. *[Rules]* |
| NFR2 | When multiple users attempt to post invoices for the same vehicle concurrently, exactly one attempt shall succeed. *[S12]* |
| NFR3 | AR and sales invoice paid, balance, and status values shall remain consistent after each receipt is posted. *[S14, S15]* |

### Accuracy and Data Integrity

| ID | Requirement |
| :-------------- | :------------ |
| NFR4 | Monetary values and calculations shall use decimal arithmetic and be rounded to the applicable currency precision. *[Rules]* |
| NFR5 | For every bank account, book balance shall equal opening balance plus posted incoming Transactions minus posted outgoing Transactions. *[S8]* |
| NFR6 | Each posted Transaction shall have exactly one corresponding statement line, created in the same save. *[S9]* |

### Auditability

| ID | Requirement |
| :-------------- | :------------ |
| NFR7 | Records shall retain their creation date, creating user, reference, and current status. *[Rules]* |
| NFR8 | Each Transaction shall identify its source type and source number. *[S8]* |
| NFR9 | A cancelled invoice shall retain its cancellation reason, and the original invoice shall remain visible. *[S13]* |

### Security and Privacy

| ID | Requirement |
| :-------------- | :------------ |
| NFR10 | Bank account list views shall never display a complete account number; account numbers shall be masked. *[S7]* |

### Usability

| ID | Requirement |
| :-------------- | :------------ |
| NFR11 | When multiple search or filter criteria are selected, each returned list item shall satisfy all selected criteria. *[S5, S13, S17]* |
| NFR12 | Lists shall display one current status per record, and vehicle margin shall be shown as unavailable when it cannot be calculated rather than as an error. *[S5]* |

# Change Management Plan

## 1. Preparing the dealership

Before installation, we will meet with the owner and staff to learn how they currently handle sales, purchasing, inventory and accounting. We will compare this with what the new system covers (master data, inventory, banking, sales invoices and accounts receivable) and identify what will change.

The dealership will choose a staff "champion" to attend early demos, collect feedback and answer basic questions. The owner and champion will decide who is responsible for data accuracy, user access and launch approval.

## 2. Training staff

Each group will practise the tasks for its role:

- **Sales:** manage customers, find vehicles, create and post invoices, and record payment terms.
- **Purchasing and inventory:** manage vendors, vehicles and parts.
- **Accounting:** set up bank accounts, review transactions and simulated bank statements, record customer payments and check balances.
- **Administrators:** manage accounts and access, and back up and restore data.

Training will use a practice system with sample data, supported by short guides. Staff will get access to the live system once they can complete their tasks without help. A follow-up session is planned about two weeks after launch; this is a proposed schedule for the team to confirm. Reporting is not covered because it is outside the current scope.

## 3. Working with existing software

We will list the dealership's current tools and records, then decide whether the new system will replace each one, share data with it or leave it unchanged. We will also agree on which source is correct for each type of data.

Existing data will be cleaned and imported into the new PostgreSQL database through a controlled import process. A trial import will check for missing or duplicate records and confirm that counts and financial totals match. We will also test the system on the dealership's computers, browsers, printers and network.

The system will not connect to a live bank. Any new external connection must be reviewed and approved as a future change.

## 4. Rolling out in stages

The system will launch in this order: master data (Phase 1), inventory (Phase 2), banking (Phase 3), sales invoicing (Phase 4) and accounts receivable (Phase 5). Each stage will be tested with a few users before moving on. Banking must be ready before sales receipts and receivables are enabled, in keeping with the user-story dependencies.

If the owner approves, the old process will remain available for up to two weeks to compare results; this overlap period is a proposed value to confirm before launch. Financial transactions must not be entered separately in both systems. The old process will be retired once the records match and the owner approves. If a serious problem occurs, we will pause that stage and use an agreed backup process.

## 5. Resolving issues

Staff will record problems in a shared log, including what happened, what they expected, where it occurred and how to repeat it. Each issue will be given an owner and a priority. The following response targets are proposed for initial review, not guaranteed fix times:

| Priority | Example | Target response |
| :----------: | :---------- | :---------- |
| Critical | System is down or financial data looks wrong | Same business day |
| High | A main task is blocked but has a safe workaround | Within 2 business days |
| Low | Appearance issue or improvement request | Next scheduled update |


## 6. Measuring success

We plan to review progress weekly for the first month, then monthly for two more months; this proposed schedule should be confirmed by the owner and team. We will check system use, open issues and their age, data accuracy and tasks that staff find difficult. The results will guide further training and fixes. Changes will be tested against affected requirements before release, and user guides will be updated as needed.

# Traceability links

The following tables connect the in-scope requirements to the design artifacts that represent them. Requirement ID ranges refer to the sequential IDs in the Functional and Non-Functional Requirements tables above.

## Use Case Diagram Traceability

| Artifact ID | Artifact Name | Requirement ID |
| :---------- | :---------- | :---------- |
| UC-SI | [Create Sales Invoice](../artifacts/useCaseDiagram/CreateInvoice.png) | FR58-FR70 |
| UC-PV | [Purchase Vehicle](../artifacts/useCaseDiagram/purchaseVehicle.png) | FR21-FR25 |

## Class Diagram Traceability

| Artifact ID | Artifact Name | Requirement ID |
| :---------- | :---------- | :---------- |
| DCD-1, DTD-1 | Domain Story 1 — [Manage customers](../artifacts/classDiagram/DomainClassDiagram/story1.png); Detailed [Manage customers](../artifacts/classDiagram/DetailClassDiagram/story1.png) | FR1-FR7 |
| DCD-2, DTD-2 | Domain Story 2 — [Manage employees](../artifacts/classDiagram/DomainClassDiagram/story2.png); Detailed [Manage employees](../artifacts/classDiagram/DetailClassDiagram/story2.png) | FR10-FR15 |
| DCD-3, DTD-3 | Domain Story 3 — [Manage vendors](../artifacts/classDiagram/DomainClassDiagram/story3.png); Detailed [Manage vendors](../artifacts/classDiagram/DetailClassDiagram/story3.png) | FR16-FR20 |
| DCD-4, DTD-4 | Domain Story 4 — [Add vehicle](../artifacts/classDiagram/DomainClassDiagram/story4.png); Detailed [Add vehicle](../artifacts/classDiagram/DetailClassDiagram/story4.png) | FR21-FR25 |
| DCD-5, DTD-5 | Domain Story 5 — [Browse vehicles](../artifacts/classDiagram/DomainClassDiagram/story5.png); Detailed [Browse vehicles](../artifacts/classDiagram/DetailClassDiagram/story5%20with%20calculateProfit%20method.png) | FR26-FR29 |
| DCD-6, DTD-6 | Domain Story 6 — [Manage parts](../artifacts/classDiagram/DomainClassDiagram/story6.png); Detailed [Manage parts](../artifacts/classDiagram/DetailClassDiagram/Story6%20with%20private%20service%20methods.png) | FR30-FR35 |
| DCD-7 | Domain Story 7 — [Banks and accounts](../artifacts/classDiagram/DomainClassDiagram/story7.png) | FR36-FR41 |
| DCD-8, DTD-8 | Domain Story 8 — [Transaction ledger](../artifacts/classDiagram/DomainClassDiagram/story8.png); Detailed [Transaction ledger](../artifacts/classDiagram/DetailClassDiagram/story8.png) | FR42-FR48 |
| DCD-9, DTD-9 | Domain Story 9 — [Statement lines](../artifacts/classDiagram/DomainClassDiagram/story9.png); Detailed [Statement lines](../artifacts/classDiagram/DetailClassDiagram/story9.png) | FR49-FR53 |
| DCD-10, DTD-10 | Domain Story 10 — [Account transfers](../artifacts/classDiagram/DomainClassDiagram/story10.png); Detailed [Account transfers](../artifacts/classDiagram/DetailClassDiagram/story10.png) | FR54-FR57 |
| DCD-11, DTD-11 | Domain Story 11 — [Draft sales invoice](../artifacts/classDiagram/DomainClassDiagram/story11.png); Detailed [Draft sales invoice](../artifacts/classDiagram/DetailClassDiagram/story11.png) | FR58-FR65 |
| DCD-12, DTD-12 | Domain Story 12 — [Post sales invoice](../artifacts/classDiagram/DomainClassDiagram/story12.png); Detailed [Post sales invoice](../artifacts/classDiagram/DetailClassDiagram/story12.png) | FR66-FR70 |
| DCD-13, DTD-13 | Domain Story 13 — [Cancel and browse invoices](../artifacts/classDiagram/DomainClassDiagram/story13.png); Detailed [Cancel and browse invoices](../artifacts/classDiagram/DetailClassDiagram/story13.png) | FR71-FR74 |
| DCD-13.1, DTD-13.1 | Domain Story 13.1 — [Customer invoices](../artifacts/classDiagram/DomainClassDiagram/story13.1.png); Detailed [Customer invoices](../artifacts/classDiagram/DetailClassDiagram/story13.1.png) | FR75-FR79 |
| DTD-14 | Detailed Story 14 — [Payment condition, receipt, and AR](../artifacts/classDiagram/DetailClassDiagram/story14.png) | FR80-FR88 |
| DCD-15, DTD-15 | Domain Story 15 — [Later customer payment](../artifacts/classDiagram/DomainClassDiagram/story15.png); Detailed [Later customer payment](../artifacts/classDiagram/DetailClassDiagram/story15.png) | FR89-FR94 |
| DCD-16, DTD-16 | Domain Story 16 — [Unlinked receipt](../artifacts/classDiagram/DomainClassDiagram/story16.png); Detailed [Unlinked receipt](../artifacts/classDiagram/DetailClassDiagram/story16.png) | FR95-FR99 |
| DCD-17, DTD-17 | Domain Story 17 — [AR list and aging](../artifacts/classDiagram/DomainClassDiagram/story17.png); Detailed [AR list and aging](../artifacts/classDiagram/DetailClassDiagram/story17.png) | FR100-FR103 |
| DCD-18, DTD-18 | Domain Story 18 — [Customer balances](../artifacts/classDiagram/DomainClassDiagram/story18.png); Detailed [Customer balances](../artifacts/classDiagram/DetailClassDiagram/story18.png) | FR8-FR9 |

## Activity Diagram Traceability

| Artifact ID | Artifact Name | Requirement ID |
| :---------- | :---------- | :---------- |
| AD-SI | [Create Invoice](../artifacts/activityDiagram/activityCreateInvoice.png) | FR58-FR70, FR80-FR88, NFR1, NFR3 |
| AD-PV | [Purchase Vehicle](../artifacts/activityDiagram/activityPurchaseVehicle.png) | FR21-FR25 |

# Software Artifacts

This section provides access to the project documents and design artifacts that support and illustrate the requirements in this SRS.

* [Incremental User Stories (PDF)](AutoPlex_Motors_Incremental_User_Stories.pdf)
* [Mid-term SRS](https://github.com/blessedneelesh/AutoPlexMotors.github.io/blob/main/docs/software_requirements_specification.md)
* [Proposal for AutoPlex Motors](https://github.com/blessedneelesh/GVSU-CIS641-FullStackDeveloper/blob/main/docs/proposal-template.md)
* [Project Link](https://github.com/blessedneelesh/GVSU-CIS641-FullStackDeveloper)
* [AutoPlex Motors project site](https://blessedneelesh.github.io/AutoPlexMotors.github.io/)
* [AutoPlex Motors Database DDL](AutoPlex_motors_DDL.sql)
* [AutoPlex Motors Database DML](AutoPlex_motors_DML.sql)
