class TransactionWeek {
  final int year;
  final int week;
  final DateTime? dateFrom;
  final DateTime? dateTo;
  final String totalOrders;
  final String completedOrders;
  final String totalRevenue;
  final String vendorTotalAmount;
  final String settledOrders; // "0" = Not Paid, "1" = Paid

  TransactionWeek({
    required this.year,
    required this.week,
    this.dateFrom,
    this.dateTo,
    required this.totalOrders,
    required this.completedOrders,
    required this.totalRevenue,
    required this.vendorTotalAmount,
    required this.settledOrders,
  });
}
