-- ERP Purchase-to-Pay validation queries (SQLite/PostgreSQL compatible)
-- Q1: POs pending approval
SELECT po_number, supplier_name, po_amount FROM purchase_orders WHERE po_status='Pending Approval';
-- Q2: Quantity mismatch (ordered vs received)
SELECT p.po_number, p.order_qty, g.received_qty, (p.order_qty-g.received_qty) AS short_qty
FROM purchase_orders p JOIN goods_receipts g ON g.po_number=p.po_number
WHERE g.received_qty <> p.order_qty;
-- Q3: Three-way match failure (PO amount vs invoice amount)
SELECT p.po_number, p.po_amount, i.invoice_number, i.invoice_amount, (i.invoice_amount-p.po_amount) AS diff
FROM purchase_orders p JOIN invoices i ON i.po_number=p.po_number
WHERE i.invoice_amount <> p.po_amount;
-- Q4: POs with no goods receipt (material not received)
SELECT p.po_number, p.supplier_name, p.po_date FROM purchase_orders p
LEFT JOIN goods_receipts g ON g.po_number=p.po_number WHERE g.po_number IS NULL;
-- Q5: Invoices pending payment, oldest first
SELECT invoice_number, po_number, invoice_date, invoice_amount FROM invoices
WHERE payment_status='Pending' ORDER BY invoice_date;
-- Q6: Spend by supplier
SELECT supplier_name, COUNT(*) AS po_count, SUM(po_amount) AS total_spend
FROM purchase_orders GROUP BY supplier_name ORDER BY total_spend DESC;
-- Q7: Received but not invoiced (GR/IR pending)
SELECT g.grn_number, g.po_number FROM goods_receipts g
LEFT JOIN invoices i ON i.po_number=g.po_number WHERE i.po_number IS NULL;
