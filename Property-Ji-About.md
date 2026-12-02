![Property Ji logo](Property-Ji-logo.png)

# Property Ji

**Property Management System**

Manages owned or managed properties, units, tenants, rent, maintenance and documents.

Property Ji runs on **Android phones** and **Windows PCs**, keeps working **without internet**, and shares your organisation's data safely between everyone who uses it.

---

## Who is it for?

Everyone in your organisation gets a role, and sees only what that role needs.

| Role | What they can do |
|---|---|
| **Organisation Admin** | Everything: properties, tenants, rent, expenses, users and reports. |
| **Property Manager** | All properties, approvals, waivers and reports. |
| **Accountant** | Rent, receipts and expenses. |
| **Maintenance Staff** | Requests and jobs. |
| **Owner** | Own property statements. |
| **Tenant** | Own unit, rent and requests. |

---

## What you can manage

Property Ji has 6 main areas:

- **Properties and units**
- **Tenants**
- **Dues and receipts**
- **Maintenance requests**
- **Expenses and statements**
- **Documents and expiry**

### Properties and units

**You record:** Unit number, Block / property / address, Type, Area (sq ft), Monthly rent / charge, Deposit, Owner, Owner mobile (logs in with this), Status.
- **Type:** Flat / House / Shop / Office / Land
- **Status:** Vacant / Occupied / Under repair
- **Colour-coded rows:** light red when overdue or expired, orange when due soon, green when fine.
- **Shows what belongs to it:** tenants, maintenance requests, documents, on the same screen.
- **One-tap actions:** “Under repair”, “Repaired”. Available to: Organisation Admin, Property Manager.

### Tenants

**You record:** Tenant name, Mobile (logs in with this), Type, ID proof, Unit, Start date, End date, Monthly rent / charge, Yearly increase %, Notice period (days), Deposit held, Deposit adjusted, Deposit refunded, Status, Left on.
- **Type:** Tenant
- **Status:** Active / Notice / Vacated
- **Linked to:** unit, so you pick them from a list instead of retyping.
- **Colour-coded rows:** light red when overdue or expired, orange when due soon, green when fine.
- **Shows what belongs to it:** dues and receipts, maintenance requests, on the same screen.
- **One-tap actions:** “Give notice”, “Vacated”. Available to: Organisation Admin, Property Manager.

### Dues and receipts

**You record:** Tenant, Type, For month, Amount, Due date, Paid on, Payment mode, Late fee / interest, Total, Status, Notes.
- **Type:** Rent / Maintenance / Late fee / Other
- **Payment mode:** Cash / UPI / Cheque / Bank transfer / Card
- **Status:** Due / Paid / Waived
- **Linked to:** tenant, so you pick them from a list instead of retyping.
- **Numbered automatically:** PRT-yyyy-nnn.
- **Colour-coded rows:** light red when overdue or expired, orange when due soon, green when fine.
- **One-tap action:** “Collect”. Available to: Organisation Admin, Property Manager, Accountant.
- **One-tap action:** “Waive”. Available to: Organisation Admin, Property Manager.

### Maintenance requests

**You record:** Issue, Unit, Tenant, Category, Priority, Details, Raised on, Assigned to, Cost, Status, Resolved on.
- **Category:** Plumbing / Electrical / Lift / Cleaning / Security / Other
- **Priority:** Low / Medium / High
- **Status:** Open / Assigned / Resolved / Closed
- **Linked to:** unit, tenant, so you pick them from a list instead of retyping.
- **Colour-coded rows:** light red when overdue or expired, orange when due soon, green when fine.
- **One-tap actions:** “Assign”, “Resolve”. Available to: Organisation Admin, Property Manager, Maintenance Staff.

### Expenses and statements

**You record:** Date, Expense head, Details, Unit (if for one), Amount, Paid to, Paid by.
- **Expense head:** Repairs / Taxes / Utilities / Insurance / Management fee / Other
- **Paid by:** Cash / UPI / Cheque / Bank transfer / Card
- **Linked to:** unit, so you pick them from a list instead of retyping.
- **Colour-coded rows:** light red when overdue or expired, orange when due soon, green when fine.

### Documents and expiry

**You record:** Document, Type, Unit, Expiry / renewal date, Link to the file, Notes.
- **Type:** Title deed / Tax receipt / Insurance / Agreement / Other
- **Linked to:** unit, so you pick them from a list instead of retyping.
- **Colour-coded rows:** light red when overdue or expired, orange when due soon, green when fine.

### Highlights

Beyond simple record keeping, Property Ji includes:

- Properties and units.
- Tenants with deposit and agreement.
- Automatic monthly rent schedule with yearly increase and late fee.
- Receipts.
- Maintenance requests with priority and cost.
- Expenses.
- Owner login and owner statement report.
- Documents with expiry alerts.

---

## Alerts that tell you what needs attention

Rows are colour-coded, and an alerts screen lists everything that needs attention. It is worked out on your own device, so it works offline too.

- 🔴 **Light red**: Overdue / expired. Rent unpaid, agreement or insurance expired.
- 🟠 **Orange**: Due soon. Rent due or agreement ending within the alert period.
- 🟢 **Green**: In order. Paid and valid.

---

## Dashboard, search and reports

- **Dashboard:** the figures that matter at a glance, items that need attention, and shortcuts to every area.
- **Search:** one search box across everything you are allowed to see.
- **10 ready-made reports:**

  - Occupancy
  - Dues
  - Collections
  - Arrears by tenant
  - Agreements ending
  - Deposits
  - Maintenance requests
  - Expenses and statements
  - Documents expiring
  - Owner statement

  Choose a report and a period, view it on screen, or download it as **Excel, PDF or CSV**.

---

## Who can see and change what

*Edit* means the role can add and change records; *View* means read-only.

| Module | Organisation Admin | Property Manager | Accountant | Maintenance Staff | Owner | Tenant |
|---|---|---|---|---|---|---|
| Properties and units | Edit | Edit | View | View | View | View |
| Tenants | Edit | Edit | View | View | View | View |
| Dues and receipts | Edit | Edit | Edit | View | View | View |
| Maintenance requests | Edit | Edit | View | Edit | View | Edit |
| Expenses and statements | Edit | Edit | Edit | View | – | – |
| Documents and expiry | Edit | Edit | View | View | – | – |

People can be assigned to specific portfolios, and then see only the records of the portfolios they belong to. This is checked on the device **and again** in the organisation's shared sheet, so hiding a screen is never the only protection.

---

## Works without internet

Every phone and PC keeps its own copy of your data. You can add and change records anywhere, with or without a connection. When the internet is available, the app shares changes with your organisation's **own Google Sheet**, which holds the shared copy. There is no other server and no subscription server to depend on.

If two people change the same record at the same time, the app shows both versions **side by side** and lets you choose which to keep. Nothing is overwritten silently.

---

## Signing in (no passwords to remember)

1. **The administrator sets up the organisation once.** Choose *I am the admin*, enter your mobile number, name and organisation name, and connect the organisation's own Google Sheet by pasting a small script (an in-app guide walks you through it, with a *Copy script* button). The organisation is created and an **invite code** is shown.
2. **Each team member asks for access.** Choose *I am a user*, enter your mobile number, name and the invite code, and tap *Request access*.
3. **The administrator approves** the request under *Users & roles* and gives the person one or more roles.
4. From then on the app **opens straight in**. Each approved device keeps its own secret key; the shared sheet stores only a fingerprint of it.

The administrator can approve or reject requests, change roles, disable a person who has left, sign everyone out of every device, and recover the organisation on a new phone or PC with the admin key.

---

## Backup, history and your data

- **Password-protected backups:** create an encrypted backup of everything on your device, store it wherever you like, and check that it can be restored.
- **Change history:** an audit log records who changed what, and when.
- **Your own logo and organisation name:** the administrator can set them in the app.
- **Your data is yours:** it lives on your devices and in your own Google Sheet.

---

## Where things stand today

The **Android app** and the **Windows app** are both built (27 Nov 2026) and have passed our automated checks of the screens, forms, reports and business rules, and of the permission rules in the shared sheet.

**What this means for you**

- The Android app is a ready-to-install file and the Windows app is a ready-to-run folder. Neither is in the Google Play Store or the Microsoft Store yet.
- We have not yet tried them on real devices in the field. If you would like to pilot it with your team, contact us.

---

## Frequently asked questions

**Do we need internet to use Property Ji?**  
No. Everything works offline. Internet is only needed to share changes between devices.

**Where is our data stored?**  
On each device, and in a Google Sheet that belongs to your organisation. We do not keep your data on our servers.

**Can several people use it at once?**  
Yes. Each person is approved by the administrator and given a role. Changes are shared when devices connect.

**What if someone leaves the organisation?**  
The administrator disables the account, and can sign that person out of every device.

**We have more than one portfolio. Can each see its own records?**  
Yes. Assign people to a portfolio and they see only that portfolio's records.

**Can I take my data out?**  
Yes. Every report can be downloaded as Excel, PDF or CSV, and encrypted backups can be created at any time.

**Is there an iPhone version?**  
Not yet. Today there are Android and Windows apps.
