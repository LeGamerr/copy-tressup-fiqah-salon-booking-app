# Evidence screenshots for CR-04.


# CR-04: Extract Shared Discount Helper

## 1. Maintenance Overview
- **Change Request:** CR-04
- **Maintenance Category:** Preventive Maintenance
- **Maintenance Technique:** Code Refactoring
- **Version Tag:** `v1.0.0-CR04`
- **Merge Commit:** `f33ffd3`

CR-04 aims to improve software maintainability by extracting
duplicated discount calculations from the admin and staff
appointment completion dialogs into a shared discount helper.

The existing discount rules remain unchanged:
- 5% discount per 100 redeemed points.
- Maximum discount percentage of 20%.
- Maximum discount amount of RM50.

## 2. Evidence Contents
| File / Folder | Description |
|---|---|
| `screenshots/` | Supporting screenshots of change control, implementation, pull request review, verification and version tagging. |
| CR-04 Discount Calculation Verification Table | Summary of test cases, expected results, actual results and verification status. |
| `discount_helper.dart` | Copy of the actual shared discount helper extracted from the tagged version `v1.0.0-CR04`. |
| `verify_cr04.dart` | Independent Dart verification script that compares the original and refactored discount calculations. |
| `cr04-verification-results.txt` | Actual terminal output from executing the eight calculation test cases. |

## 3. Verification Approach
Two verification techniques were applied:

### Structural Verification
Git commands were used to inspect the original and refactored
source code, confirm the removal of duplicated discount logic,
verify shared helper usage in both completion dialogs and
check the maintenance scope.

### Calculation Verification
Eight independent Dart test cases were executed to verify:
- Discount calculation without redeemed points.
- Minimum points threshold.
- Normal discount calculation.
- Maximum percentage discount of 20%.
- Maximum monetary discount of RM50.
- Consistency between original and refactored calculations.

## 4. Reproducing the Calculation Verification
Prerequisite: Dart SDK installed.

Navigate to the CR-04 evidence directory and execute:

```bash
dart verify_cr04.dart
```

The verification script imports the extracted
`discount_helper.dart` and displays the expected results,
actual results and PASS or FAIL status for each test case.

## 5. Verification Limitations
Verification was conducted in an isolated local environment
using the source code extracted from `v1.0.0-CR04`.

Full Flutter application execution, runtime UI testing and
live Firebase integration were not performed.

Verification was conducted after merging and version tagging.
The existing application source code and version tag were
not modified during verification.

## 6. Conclusion
The preventive maintenance change reduces code duplication
and improves maintainability while preserving the existing
discount calculation rules for the tested inputs.

All supporting files in this directory are maintained as
evidence for CR-04 in Part B1, B2, B4, and B5 of the TMA4093 Software Maintenance
and Configuration Management Project dcocumentation.
