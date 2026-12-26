# Configuration Audit Records

**Auditor:** Akmal Firdaus Bin Suhaimi
**Repository:** `copy-tressup-fiqah-salon-booking-app`
**Audit:** 2026-12-26, before the final tag `v1.1.0-demo` (Figure A4.4), on `main` at `6832a5a`
**Earlier draft:** 2026-12-24, CR-01 only. This record replaces it.

| Audit check (Figure A4.4) | CR-01 | CR-02 | CR-03 | CR-04 | How it was checked |
| :--- | :---: | :---: | :---: | :---: | :--- |
| 1. Issue is approved and labelled | Pass | Pass | F1 | F1 | Labels and timeline of issues #1, #12, #5 and #7 |
| 2. Branch and commit names follow A4.2 | Pass | Pass | Pass | F2 | Branch names, and the commit lists of PRs #2, #13, #6 and #8 |
| 3. `git diff` shows only listed CI files | Pass | Pass | Pass | Pass | `git diff --name-only <merge>^1 <merge>` |
| 4. Dummy code labelled `// SIMULATED`, no secrets added | Pass | Pass | Pass | Pass | `git diff <merge>^1 <merge>`. See F5 for the baseline |
| 5. Pull request reviewed by a second member | F3 | Pass | Pass | Pass | Review times compared with merge times |
| 6. Verification evidence attached | F4 | F4 | F4 | F4 | `docs/evidence/CR-01/` to `docs/evidence/CR-04/` |
| **Result** | **Pass, findings closed** | **Pass, finding closed** | **Pass, findings closed** | **Pass, findings closed or accepted** | |

Merge commits: CR-01 `f83d097`, CR-02 `0a8fa0c`, CR-03 `4cdedf4`, CR-04 `f33ffd3`.

## Findings (Malaysia time)

| ID | Finding | Fix | State |
| :--- | :--- | :--- | :--- |
| F1 | CR-03 and CR-04: the CR's author added the `approved` label after the merge (25 Dec, 16:44 and 21:11). Another member had approved each pull request before its merge (15:07 and 20:01). | A member who is not the author commented an approval on issues #5 and #7 on 26 Dec, at 18:47 and 18:48. | Closed |
| F2 | CR-04: the five branch commits do not have `(#7)`, and one has no colon after the CR ID. | None. PR #8 links issue #7, and the history stays as it is. | Accepted, minor |
| F3 | CR-01: PR #2 was merged on 24 Dec at 03:13, before its first review at 03:33. | A second member approved PR #2 on 26 Dec at 00:23. | Closed |
| F4 | All CRs: the evidence files were added to `docs/evidence/` after the merge, and the issues were already closed. | All four folders were filled by this audit. | Closed |
| F5 | Baseline, not caused by a CR: `lib/firebase_options.dart` and `android/app/google-services.json` are in the repository with API keys. | The Firebase project owner restricts or replaces the keys. | Open, baseline |

## Notes for the release

- `v1.0.0-CR02` and `v1.0.0-CR03` are lightweight tags. A4.3 asks for annotated tags.
- `v1.0.0-CR03` is on `daa760d`, a later merge than `4cdedf4`, so it also contains CR-04.
- Nine evidence commits went straight to `main` without a pull request.
