# Evidence for CR-02

CR-02: Replace deprecated `withOpacity()` in the booking page (Adaptive Maintenance)

- Issue: https://github.com/LeGamerr/copy-tressup-fiqah-salon-booking-app/issues/12
- Branch: `change/CR-02-replace-withopacity`
- Pull request: https://github.com/LeGamerr/copy-tressup-fiqah-salon-booking-app/pull/13
- Merge commit: https://github.com/LeGamerr/copy-tressup-fiqah-salon-booking-app/commit/0a8fa0cafba4d0e7d7b22b32eb68fdf799173893
- Version tag: https://github.com/LeGamerr/copy-tressup-fiqah-salon-booking-app/releases/tag/v1.0.0-CR02

## Files

| File | What it shows |
|---|---|
| `bookingpage.diff` | The 10 changed calls in `lib/bookingpage.dart` |
| `analyze_before.txt` | `flutter analyze` before the change: 207 issues |
| `analyze_after.txt` | `flutter analyze` after the change: 197 issues, none new |
| `cr02_color_check_test.dart` | Test that compares each old colour with its new one |
| `color_check.txt` | Result of that test: all 10 match |
| `CR-02_Merged_pull_request.png` | Screenshot of the merged pull request, with its review and issue |
| `CR-02_Colour_check.png` | Screenshot of `color_check.txt` on GitHub |

## Limits

- Checked on Flutter 3.50.4, on the change before it was merged. The merged file is identical.
- The full app was not run, because `.env` and `assets/service_account.json` are private and not in the repository.
- `widget_test.dart` fails before and after this change, for reasons this change does not touch.
