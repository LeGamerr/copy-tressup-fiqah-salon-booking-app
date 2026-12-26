
import 'discount_helper.dart';

// Original calculation before CR-04 refactoring.
List<double> originalCalculation(int points, double bill) {
  double percent = (points / 100).floor() * 0.05;

  if (percent > 0.20) {
    percent = 0.20;
  }

  double discount = bill * percent;

  if (discount > 50.0) {
    discount = 50.0;
  }

  return [percent, discount, bill - discount];
}

void main() {
  // Points, bill, expected percentage, discount, final amount.
  final testCases = [
    [0, 100.0, 0.00, 0.0, 100.0],
    [99, 100.0, 0.00, 0.0, 100.0],
    [100, 100.0, 0.05, 5.0, 95.0],
    [200, 100.0, 0.10, 10.0, 90.0],
    [400, 100.0, 0.20, 20.0, 80.0],
    [500, 100.0, 0.20, 20.0, 80.0],
    [400, 400.0, 0.20, 50.0, 350.0],
    [500, 300.0, 0.20, 50.0, 250.0],
  ];

  int passed = 0;

  print('==========================================');
  print('CR-04 CALCULATION VERIFICATION');
  print('Version: v1.0.0-CR04');
  print('Merge commit: f33ffd3');
  print('==========================================');

  for (int i = 0; i < testCases.length; i++) {
    final points = testCases[i][0].toInt();
    final bill = testCases[i][1].toDouble();
    final expectedPercent = testCases[i][2].toDouble();
    final expectedDiscount = testCases[i][3].toDouble();
    final expectedTotal = testCases[i][4].toDouble();

    final original = originalCalculation(points, bill);

    // Execute the actual shared discount helper.
    final actualPercent =
        DiscountHelper.calculateDiscountPercent(points);

    final actualDiscount =
        DiscountHelper.calculateDiscountAmount(
            bill, actualPercent);

    final actualTotal =
        DiscountHelper.calculateFinalAmount(
            bill, actualDiscount);

    final success =
        (actualPercent - expectedPercent).abs() < 0.0001 &&
        (actualDiscount - expectedDiscount).abs() < 0.0001 &&
        (actualTotal - expectedTotal).abs() < 0.0001 &&
        (actualPercent - original[0]).abs() < 0.0001 &&
        (actualDiscount - original[1]).abs() < 0.0001 &&
        (actualTotal - original[2]).abs() < 0.0001;

    if (success) {
      passed++;
    }

    print('');
    print('TC04-0${i + 1}: ${success ? "PASS" : "FAIL"}');
    print('Points: $points | Bill: RM${bill.toStringAsFixed(2)}');
    print('Expected percentage: ${(expectedPercent * 100).toStringAsFixed(0)}%');
    print('Actual percentage: ${(actualPercent * 100).toStringAsFixed(0)}%');
    print('Expected discount: RM${expectedDiscount.toStringAsFixed(2)}');
    print('Actual discount: RM${actualDiscount.toStringAsFixed(2)}');
    print('Original total: RM${original[2].toStringAsFixed(2)}');
    print('Expected total: RM${expectedTotal.toStringAsFixed(2)}');
    print('Actual total: RM${actualTotal.toStringAsFixed(2)}');
  }

  print('');
  print('==========================================');
  print('Total tests: ${testCases.length}');
  print('Passed: $passed');
  print('Failed: ${testCases.length - passed}');
  print('Overall result: ${passed == testCases.length ? "PASS" : "FAIL"}');
  print('==========================================');

  if (passed != testCases.length) {
    throw StateError('CR-04 verification failed.');
  }
}
