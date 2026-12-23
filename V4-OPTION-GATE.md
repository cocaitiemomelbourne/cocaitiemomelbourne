# P0 option integration gate
Do not resume UI rollout until option identity, SKU components, quantity, unit and surcharge are shared by menu, POS, order editor, customer checkout and FIFO. Preserve historical snapshots. Do not infer cost from display labels or array positions. Legacy mappings must be verified against actual recipes; ambiguous mappings block migration. No production database writes or paid resources.

Acceptance: rename/reorder preserves identity and price; add/remove changes new orders only; combined choices allocate every component; quantity and unit validated; missing earliest FIFO cost blocks estimate; order edit/cancel reverses exact allocations; stale menu revision rejected. V3 compatibility required before rollout.

Current change: V4 recipe estimate no longer skips oldest available lot with missing cost. Synthetic case passed. Full shared option schema and database integration not implemented.
