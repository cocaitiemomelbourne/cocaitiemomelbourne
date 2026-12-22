# V4 initial audit

Production metadata inventory: public 43 tables and 3 views; cct_internal 33 tables. No customer rows copied. Static scan of manager-spa.js found 25 distinct literal rpc calls; dynamic RPC calls and legacy pages require further inventory.

## Required regression coverage
- Order create/retry/edit/cancel/complete; measured quantities and preorder.
- FIFO allocation, lot edit, waste/void, recipe options, sauce deduplication and historical reports.
- Payment, tips, discounts and shipping exclusion; monthly/year totals reconcile.
- PIN lockout and expiry; concurrent writes; printing and responsive UI.

## Isolation
V4 entry script and manifest disabled; production config removed from V4 branch. Legacy pages inherited from baseline are not approved for preview deployment. Separate database and isolated deployment still required. No production changes.
