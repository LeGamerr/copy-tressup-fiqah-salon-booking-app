import 'lib/discount_helper.dart';

void main() {
  final cases = [
    [0, 100.0, 0.0, 100.0],
    [99, 100.0, 0.0, 100.0],
    [100, 100.0, 5.0, 95.0],
    [200, 100.0, 10.0, 90.0],
    [400, 100.0, 20.0, 80.0],
    [500, 100.0, 20.0, 80.0],
    [400, 250.0, 50.0, 200.0],
    [500, 300.0, 50.0, 250.0],
  ];

  for (int i = 0; i < cases.length; i++) {
    final points = cases[i][0].toInt();
    final bill = cases[i][1].toDouble();
    final expectedDiscount = cases[i][2].toDouble();
    final expectedTotal = cases[i][3].toDouble();

    final percent =
        DiscountHelper.calculateDiscountPercent(points);

    final discount =
        DiscountHelper.calculateDiscountAmount(bill, percent);

    final total =
        DiscountHelper.calculateFinalAmount(bill, discount);

    final passed =
        (discount - expectedDiscount).abs() < 0.0001 &&
        (total - expectedTotal).abs() < 0.0001;

    print(
      'TC04-0${i + 1}: '
      'Discount RM${discount.toStringAsFixed(2)}, '
      'Total RM${total.toStringAsFixed(2)} - '
      '${passed ? "PASS" : "FAIL"}',
    );
  }
}
