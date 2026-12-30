# V4 progress — 2026-12-30
Scope: v4-development only. No production DB writes, V2/V3 edits, deployment, paid resources or customer data in repository. Preserve RECONCILIATION-POLICY.md; no repeat approval. Never weaken tests.

## Step 1 — IN PROGRESS
Evidence: main fb48caf83da59c733bfec0a6e2075c453620b4d6; common base edabe433cdce185373cecc230a497564efe915bb; V4 prior CI update 18af400168c7c135ecf81b2fde32616472a5c30b. Compare confirms 30 main commits. Initial classification by commit subject only; inspect each patch before final classification. Shared changed files: manager-spa.js, manager-spa.html, order-manager.html, tiem-manager-v2.html, DATA-CONSISTENCY-GATE.md. Do not overwrite V4 isolation/config or edit legacy V2/V3 pages; port needed behavior to V4-native code. No merge performed.

| Commit | Subject | Provisional disposition |
|---|---|---|
| fb48caf83da5 | Edit off-menu unit costs directly in order item forms with isolated cost-only saves | Review/port functional changes; not yet verified |
| 622738992a37 | Include unit cost editor in Tiệm Manager V2 navigation entry | Review/port functional changes; not yet verified |
| 63e60d88e46f | Show off-menu release V3.70 in app and refresh cached script | Skip production version/cache bump; verify no functional diff |
| 6bb39c0fb32c | Enter off-menu unit costs on creation and correct them independently in order details | Review/port functional changes; not yet verified |
| 62b2cb4b5454 | POS: use actual stock rather than preorder category for availability | Review/port functional changes; not yet verified |
| bf933138fd5d | POS: prevent overselling and unlock cart on stock rejection | Review/port functional changes; not yet verified |
| 275ba10344ce | V3.66: edit receiving dates from orders and sales warnings | Review/port functional changes; not yet verified |
| f827d785e54c | V3.65: branded 58mm sales receipt, preserve kitchen ticket | Review/port functional changes; not yet verified |
| dd017510c5d2 | Establish mandatory shared data consistency release gate | Review/port functional changes; not yet verified |
| f17a0579238f | Release V3.64 canonical order display | Skip production version/cache bump; verify no functional diff |
| ec382ec35cee | Render order detail from structured order items and stored totals, flag discrepancies | Review/port functional changes; not yet verified |
| be39c43dcea8 | Release V3.63 order edit safeguards | Skip production version/cache bump; verify no functional diff |
| bc7f89e3cdaf | Add custom order lines and pre-save stale order check; clear obsolete options on product change | Review/port functional changes; not yet verified |
| b3e4feca0415 | Release V3.62 order editing | Skip production version/cache bump; verify no functional diff |
| 08a3424d5886 | Allow editing orders containing custom and measured lines with preserved cost components | Review/port functional changes; not yet verified |
| 4dd1def332c5 | Release V3.61 with visible build and update check | Skip production version/cache bump; verify no functional diff |
| 71e6c8d8b74f | Display actual running build and check deployed version without cache | Review/port functional changes; not yet verified |
| f1c376b0c757 | Release V3.60 Single recipe option alignment | Skip production version/cache bump; verify no functional diff |
| af037332a725 | Use live menu options for Single recipe estimate and flag missing recipe mappings | Review/port functional changes; not yet verified |
| 3e42bb7e47f5 | Release V3.59 verified option save | Skip production version/cache bump; verify no functional diff |
| 09f68da5a01f | Add explicit option save with database readback verification | Review/port functional changes; not yet verified |
| 440ee6dd6d44 | Release V3.58 product navigation and recipe label fix | Skip production version/cache bump; verify no functional diff |
| f504bf2747ff | Keep selected product across option and recipe navigation; show menu aliases in recipe | Review/port functional changes; not yet verified |
| 5d5107133d3b | Release V3.57 canonical option selection fix | Skip production version/cache bump; verify no functional diff |
| 8e72e04224be | Preserve canonical option selection independent of choice position and validate base price | Review/port functional changes; not yet verified |
| 585915557973 | Release V3.56 FIFO missing cost handling | Skip production version/cache bump; verify no functional diff |
| 278d070f1dca | Preserve retail FIFO consumption and flag unknown unit cost in sales analysis | Review/port functional changes; not yet verified |
| a619810b67c7 | Allocate recipe FIFO quantities through unknown-cost lots and report known cost separately | Review/port functional changes; not yet verified |
| 86b6d23bda1a | Release manager V3.55 POS menu refresh | Skip production version/cache bump; verify no functional diff |
| aa22af25dbea | Refresh POS options from menu on selection and calculate explicit option surcharges | Review/port functional changes; not yet verified |

## Step 2 — NOT STARTED
Eight existing suites including fifo-reference; CI configuration commit 18af400. No verified run yet. Preserve assertions; fix profit and all failures.

## Step 3 — NOT STARTED
Use free ephemeral PostgreSQL with schema/trigger parity, synthetic data only. No production writes or new paid resources.

## Step 4 — NOT STARTED
Test 70 target lines with synthetic equivalents and compare stock, FIFO allocations and order money; distinguish approved exception from ordinary ID-only rows and null-ID add-on. No real write until explicit approval. Exact private mapping must be recovered, never guessed or published.

Next: inspect functional commit patches and compare with V4 implementation, record per-commit evidence and conflicts, then run eight suites. No step is complete.

## Continuation — inventory/FIFO partial review
- a619810b67c7: inspected recipe FIFO patch; V4 already contains v4RecipeEstimate with unknown-cost consumption, known-cost subtotal and missing/shortage flags. No overwrite needed.
- 278d070f1dca: inspected retail FIFO patch; V4 already contains unknownRetail consumption and retains additional chronological waste handling. Added regression for unknown-cost lot followed by known-cost lot in commit 8fb2e0b49fe5df118ecf8783a6c735da0304bf0c. Test not yet run.
- 585915557973: inspected HTML patch; only V3.55→3.56 cache version bump, excluded to preserve V4 isolation.
- bf933138fd5d and 62b2cb4b5454: inspected portions of patches and confirmed V4 has stockLimit independent of preorder category and unlock on explicit stock rejection. Remaining full diff review and preorder creation vs completion distinction unresolved; do not mark complete. Existing POS blocks zero stock and treats null as unlimited; do not blindly port this behavior.
- No other commits completed; remaining 25 commits not reviewed in this continuation. Step 1 remains in progress; step 2 not started. No production access or deployment.

## PAUSED — owner instruction, 2026-12-30
Stop V4 development immediately. No further integration, tests, database setup, reconciliation or deployment until owner explicitly resumes.

Committed work in the recent sessions (v4-development only):
- 18af400168c7c135ecf81b2fde32616472a5c30b — add FIFO reference suite to offline CI matrix; no verified run.
- 5a5a1afbbfffd8a665294c1309d6015aaeb714f5 — create progress log and inventory of 30 main commits.
- 8fb2e0b49fe5df118ecf8783a6c735da0304bf0c — add retail FIFO regression; untested, correctness not verified.
- 9467cef55f75d99697a911f5ab2052be8b7fc5b6 — record partial FIFO/POS review.

Unfinished: step 1: 3 commits reviewed, 2 partially reviewed, 25 not reviewed; POS preorder vs completion and unknown stock unresolved. No functional integration commit in these sessions. Step 2: 0/8 suites verified. Step 3: no test DB created. Step 4: no 70-line verification or real data update. Preserve all approved business decisions.

Impact: recent writes were confined to v4-development (CI, test and progress files); no edits to main, V2/V3 or live app deployment, and no production database writes performed in these sessions. Main comparison against recorded baseline fb48caf: identical, ahead 0, behind 0. This is not an independent audit of external deployments or database activity by others. No paid resources created. Await owner instruction.


## 2026-12-31 · V2 workflow comparison
Ported stock detail refresh, newest-first lot editor, note restoration, used quantity validation, stock history and FIFO detail, count comparison, and Vietnamese/SKU order search to development JS. V4-specific validation and disabled HTML entry retained. Isolated JS simulations only (11 stock assertions plus notes, used quantity and search). No V4 deployment or DB changes. These checks do not certify the eight V4 suites or reconciliation gate. Still review report revision refresh and linked options.

## Order totals · 2026-12-31
Development UI checks completed-order pricing and the saved discount response, with itemized discrepancies in reports. No V4 deployment. Isolated checks only, pending full integration tests including parity with server pricing rules.
