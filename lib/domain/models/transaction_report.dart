class VendorTransactionItem {
  final int? year;
  final int? week;
  final String? dateFrom;
  final String? dateTo;
  final int? totalOrders;
  final String? completedOrders;
  final String? totalRevenue;
  final String? vendorTotalAmount;
  final String? settledOrders;

  VendorTransactionItem({
    this.year,
    this.week,
    this.dateFrom,
    this.dateTo,
    this.totalOrders,
    this.completedOrders,
    this.totalRevenue,
    this.vendorTotalAmount,
    this.settledOrders,
  });

  factory VendorTransactionItem.fromJson(Map<String, dynamic> json) =>
      VendorTransactionItem(
        year: (json['year'] as num?)?.toInt(),
        week: (json['week'] as num?)?.toInt(),
        dateFrom: json['date_from'] as String?,
        dateTo: json['date_to'] as String?,
        totalOrders: (json['total_orders'] as num?)?.toInt(),
        completedOrders: json['completed_orders']?.toString(),
        totalRevenue: json['total_revenue']?.toString(),
        vendorTotalAmount: json['vendor_total_amount']?.toString(),
        settledOrders: json['settled_orders']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'year': year,
        'week': week,
        'date_from': dateFrom,
        'date_to': dateTo,
        'total_orders': totalOrders,
        'completed_orders': completedOrders,
        'total_revenue': totalRevenue,
        'vendor_total_amount': vendorTotalAmount,
        'settled_orders': settledOrders,
      };
}

class VendorTransactionReportResponse {
  final int? errorcode;
  final String? errormessage;
  final List<VendorTransactionItem> data;

  VendorTransactionReportResponse({
    this.errorcode,
    this.errormessage,
    required this.data,
  });

  factory VendorTransactionReportResponse.fromJson(Map<String, dynamic> json) =>
      VendorTransactionReportResponse(
        errorcode: (json['errorcode'] as num?)?.toInt(),
        errormessage: json['errormessage'] as String?,
        data: (json['data'] as List<dynamic>? ?? [])
            .map((e) => VendorTransactionItem.fromJson(e))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'errorcode': errorcode,
        'errormessage': errormessage,
        'data': data.map((e) => e.toJson()).toList(),
      };
}
