  // SIMULATED CR-04
 // Shared discount calculation for admin and staff
 // appointment completion dialogs.

class DiscountHelper {
  static double calculateDiscountPercent(int pointsRedeemed) {
    double discountPercent =
        (pointsRedeemed / 100).floor() * 0.05;

    if (discountPercent > 0.20) {
      discountPercent = 0.20;
    }

    return discountPercent;
  }

  static double calculateDiscountAmount(
    double inputBill,
    double discountPercent,
  ) {
    double discountAmount = inputBill * discountPercent;

    if (discountAmount > 50.0) {
      discountAmount = 50.0;
    }

    return discountAmount;
  }

  static double calculateFinalAmount(
    double inputBill,
    double discountAmount,
  ) {
    return inputBill - discountAmount;
  }
}
