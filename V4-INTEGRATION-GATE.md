# V4 integration gate
Read-only production metadata audit: 13 required RPC names exist. No production writes.

## Observed triggers
- order_commits: aaa_cct_chicken_fifo_lock -> chicken_write_lock (O)
- order_commits: aaa_cct_food_packaging_lock -> packaging_order_lock (O)
- order_commits: aaa_cct_gv004_lock -> gv004_lock (O)
- order_commits: aaa_cct_single_fifo_lock -> single_write_lock (O)
- order_commits: cct_chicken_fifo_auto -> chicken_order_trigger (O)
- order_commits: cct_combo_fifo_auto -> combo_order_trigger (O)
- order_commits: cct_confirmed_line_fifo -> confirmed_line_order_trigger (O)
- order_commits: cct_fill_contact_email_from_text_trigger -> cct_fill_contact_email_from_order_text_v1 (O)
- order_commits: cct_fill_order_dates_from_text_on_write -> cct_fill_order_dates_from_text_v1 (O)
- order_commits: cct_food_packaging_auto -> packaging_order_trigger (O)
- order_commits: cct_gv004_auto -> gv004_order_trigger (O)
- order_commits: cct_order_sauce_auto_after -> cct_order_sauce_auto_trigger_v1 (O)
- order_commits: cct_order_sauce_undo_before -> cct_order_sauce_undo_trigger_v1 (O)
- order_commits: cct_payment_amount_audit -> audit_payment_amount (O)
- order_commits: cct_sauce_cogs_on_order -> cct_capture_sauce_cogs_v1 (O)
- order_commits: cct_single_fifo_auto -> single_order_trigger (O)
- order_commits: cct_sync_legacy_order_items_trg -> cct_sync_legacy_order_items_v1 (O)
- order_commits: normalize_order_pricing_by_fulfilment -> normalize_order_pricing_by_fulfilment (O)
- order_commits: trg_assign_simple_order_number_v1 -> assign_simple_order_number_v1 (O)
- order_commits: z_cct_measured_fifo -> measured_order_trigger (O)
- order_commits: zz_cct_sales_cost_revision -> sales_cost_changed (O)
- order_commits: zzz_cct_sync_jelly_options -> cct_sync_jelly_options_on_write_v1 (O)
- products: products_sync_id_sequence_after_insert -> cct_products_sync_id_sequence_v1 (O)

## Required isolated lifecycle tests (not yet executed)
- Receive two lots: 10 units at $2 and 10 at $3; complete sale of 12: FIFO $26, remaining 8.
- Retry identical order token: one order, no duplicate allocation.
- Edit completed sale to 8: FIFO $16, remaining 12; cancel: restore 20.
- Waste 2 from second lot: remaining 18, waste $6; void restores 20.
- Edit first lot cost to $2.50 and replay sale of 12: FIFO $31.
- Preorder must not reserve nonexistent stock; verify actual completion policy.
- Recipe option selected by stable SKU, measured 35g x 2 consumes 70g; no unselected option allocation.
- Stock count stale revision rejected; menu visibility independent of quantity; zero becomes preorder under agreed policy.
- Profit excludes shipping and inventory cash; no receivables or funding modules.
- Test concurrent completion, retry, and print on physical 58mm printer.

Blocker: isolated database not provisioned. Do not execute these write scenarios on production. No new paid resources authorized.
