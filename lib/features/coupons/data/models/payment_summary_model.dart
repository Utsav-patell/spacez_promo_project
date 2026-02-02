class PaymentSummaryModel {
  final int totalAmount;
  final int payableAmount;
  final int nights;
  final int guests;
  final String dateRange;

  PaymentSummaryModel({
    required this.totalAmount,
    required this.payableAmount,
    required this.nights,
    required this.guests,
    required this.dateRange,
  });
}
