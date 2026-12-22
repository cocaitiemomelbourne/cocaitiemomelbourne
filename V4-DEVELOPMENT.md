# Tiệm Manager V4 — development only

Baseline: V3.54, commit edabe433cdce185373cecc230a497564efe915bb.

Do not merge into the production branch or publish over V3. Do not use production Supabase for V4 write tests. A separate test database/configuration and separate preview deployment are required before running the app. Never copy customer personal data into test fixtures.

## Release gates
- Audit legacy website, V3 and database business rules.
- Preserve order, preorder, measured sales, option–SKU, recipes, FIFO, waste, pricing, tips and shipping exclusion rules.
- Reconcile historical reports and test lifecycle/concurrent operations with synthetic data.
- Test PIN, POS, printing, mobile and desktop layouts.
- Verify backup and rollback before production promotion.

Status: source branch created; isolated database and preview not yet provisioned. No production database changes authorized by this branch setup.
