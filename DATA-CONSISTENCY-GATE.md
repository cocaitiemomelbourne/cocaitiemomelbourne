# Mandatory data consistency contract (V3 and V4)
Status: release gate, not evidence of completed migration.
- order_items is canonical for line identity, quantity, historical unit price and selected components. items is a derived stock commitment, order_text is archival/derived presentation, never a competing authority for new orders.
- Missing historical data must be flagged, not silently replaced by current menu price or text guesses. Reconciliation requires evidence.
- Server transaction must lock order revision, validate, reverse exact prior allocations, allocate new components, calculate subtotal/discount/total, update projections and commit atomically. Retries must be idempotent.
- Recipe choices must reference stable ingredient IDs, not display text. Explicit choice groups distinguish fixed components. Menu, POS and checkout use same published revision; historical orders retain snapshot.
- Stock derives from receipts, commitments, allocations, waste and counts; do not equate menu visibility with stock movement.
- Reports use confirmed historical price and allocation, exclude shipping pass-through, no receivables or funding modules.
- Release tests: create/edit/cancel/retry, custom zero-price lines, measured lines, option rename/reorder, missing cost, stale concurrent edit, preorder, receipt/list/detail/report parity, FIFO reversal, historical preservation, all calendar periods.
- V4 isolated; no paid resources. No production data repair without discrepancy evidence. No claim of release readiness until end-to-end tests pass.
Known gaps: legacy order_text price fallback, legacy items fallback, stock/FIFO triggers, server revision locking, customer checkout, recipe publishing and historical audit remain unresolved.
