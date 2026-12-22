# Offline baseline
No cloud resources provisioned. Synthetic fixtures only; no network calls or production writes.
Run `node tests/sales-regression.cjs`.

- PASS — Retail FIFO
- PASS — Prior month consumes FIFO
- PASS — Cancelled order excluded
- PASS — Confirmed cost not double counted
- PASS — Unknown sauce line remains warning
- FAIL — Missing historical price must not silently use current menu price
- FAIL — Standalone sauce cost reconciles product totals

Known failures block release. This suite tests the client calculator only, not database transactions or legacy parity. A separate free database remains unprovisioned.
