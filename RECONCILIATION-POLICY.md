# Cross-version reconciliation policy
Effective 2026-12-30. Applies to V4 and all successor versions.
Business approvals are independent of software releases. Never request repeat approval solely because of a new query, migration, release, or failed technical execution.
The owner completed 23 review groups covering 67 historical orders and approved the subsequent 71 missing-ID line review. Approval is not evidence of database execution.
Approved exception: the previously confirmed three-small-packs-to-one-set conversion uses BT-002 (product ID 4), quantity 1, unit price AUD 10. Approved egg add-on retains null product ID and 50g rule. Other approved ordinary lines retain price and quantity. Exact order-line mappings must be retrieved from the private approved review, not guessed from product names or published in this repository.
Execution remains pending: prior reports stated 0/70 target lines written. Reconcile actual counts against the private approved mapping before execution; discrepancies in technical counts are not grounds for repeat business approval.
Before any production write: private backup of affected rows, verify trigger effects, preserve inventory and FIFO, verify expected old values, and provide rollback. Stop if invariants cannot be guaranteed. No V3 changes or official deployment without separate permission.
Five approved rules: reserve on confirmation; deduct on completion; preserve physical count checkpoints during historical costing; reprice all allocations of a corrected lot; allow preorder but require stock before completion.
Release checklist: inherit approved decisions; distinguish approved/pending/applied/verified; verify previously approved decisions rather than re-ask; ask only genuinely new or conflicting business rules; never publish customer data or private order-line records.
This policy is not the private reconciliation ledger and does not itself implement automatic application.
