# ERP Purchase-to-Pay Business Analysis Dashboard
## Overview
End-to-end Business Analysis project mapping the ERP **Purchase-to-Pay (P2P)** process, with AI-assisted functional specification, SQL validation, acceptance testing, and a Power BI dashboard.

**Process:** Purchase Requisition → Purchase Order → Approval → Goods Receipt (GRN) → Invoice → Three-Way Match → Payment

## Key Results (Sample Data)
| KPI | Value |
|---|---|
| Total PO Spend | ₹8,94,600 |
| Purchase Orders | 30 |
| Suppliers | 5 |
| Pending Approvals | 4 |
| Quantity Mismatches | 4 |
| Invoice Mismatches | 3 (₹1,500) |
| Missing GRN | 6 |
| Pending Payments | 15 (₹4,91,150) |
| Received Not Invoiced | 6 |
| Acceptance Tests | 20 / 20 Pass |

## What's Inside
- `functional-specification.md` — Process steps, roles, business rules, exceptions
- `process-map.md` — Mermaid flowchart of P2P process
- `data-dictionary.md` — Tables, fields, definitions
- `sql_validation_queries.sql` — 7 SQL queries: pending approvals, quantity mismatch, three-way match failure, missing GRN, pending payments, supplier spend, GR/IR
- `acceptance-test-cases.csv` — 20 UAT test cases
- `data/` — Suppliers, items, 30 POs, 24 goods receipts, 23 invoices (with realistic mismatches)
- Power BI Dashboard — 4 pages: Executive Overview, Supplier Performance, Three-Way Matching, Payment & Process Monitoring

## Tools & Skills
SQL, Power BI, DAX, Power Query, Excel, Python, SQLite, Mermaid, Business Analysis, ERP, Three-Way Match, UAT / Acceptance Testing, Data Validation

## How to Run
```bash
python setup_database.py
python run_queries.py
```
Power BI: Open dashboard → Get Data → Text/CSV → load 5 files from `data/` → create relationships → Refresh.

**Relationships:** suppliers → purchase_orders, items → purchase_orders, purchase_orders → goods_receipts, purchase_orders → invoices

## Insights
- Zenith Bearings is top supplier: ₹3,69,850 spend (7 POs)
- 13 total exceptions need action
- ₹4,91,150 pending payments across 15 invoices

**Author:** Kopparthi Lokesh  
B.Tech CSE (AI & ML) | Data Analyst / AI Engineer Fresher  
[LinkedIn](https://www.linkedin.com/in/kopparthilokesh) | [GitHub](https://github.com/kopparthiLokesh)
