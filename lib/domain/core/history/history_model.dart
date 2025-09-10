// models/maid_order_model.dart
class MaidOrderModel {
  final String id;
  final String orderNumber;
  final String customerName;
  final String address;
  final double totalAmount;
  final String status; // 'completed' or 'cancelled'
  final DateTime orderDate;

  MaidOrderModel({
    required this.id,
    required this.orderNumber,
    required this.customerName,
    required this.address,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
  });

  factory MaidOrderModel.fromJson(Map<String, dynamic> json) {
    return MaidOrderModel(
      id: json['id'],
      orderNumber: json['orderNumber'],
      customerName: json['customerName'],
      address: json['address'],
      totalAmount: json['totalAmount'].toDouble(),
      status: json['status'],
      orderDate: DateTime.parse(json['orderDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderNumber': orderNumber,
      'customerName': customerName,
      'address': address,
      'totalAmount': totalAmount,
      'status': status,
      'orderDate': orderDate.toIso8601String(),
    };
  }
}

// Dummy data
class DummyMaidOrderData {
  static List<MaidOrderModel> get completedOrders => [
    MaidOrderModel(
      id: '1',
      orderNumber: 'HB4546684',
      customerName: 'Sarah Johnson',
      address: 'Marina Mall, Dubai Marina, Dubai',
      totalAmount: 150.0,
      status: 'completed',
      orderDate: DateTime.now().subtract(const Duration(days: 2)),
    ),
    MaidOrderModel(
      id: '2',
      orderNumber: 'HB4546685',
      customerName: 'Ahmed Ali',
      address: 'Downtown Dubai, Burj Khalifa Area',
      totalAmount: 200.0,
      status: 'completed',
      orderDate: DateTime.now().subtract(const Duration(days: 5)),
    ),
    MaidOrderModel(
      id: '3',
      orderNumber: 'HB4546686',
      customerName: 'Maria Garcia',
      address: 'Jumeirah Beach Residence, Dubai',
      totalAmount: 175.0,
      status: 'completed',
      orderDate: DateTime.now().subtract(const Duration(days: 7)),
    ),
    MaidOrderModel(
      id: '4',
      orderNumber: 'HB4546687',
      customerName: 'John Smith',
      address: 'Business Bay, Dubai',
      totalAmount: 180.0,
      status: 'completed',
      orderDate: DateTime.now().subtract(const Duration(days: 10)),
    ),
    MaidOrderModel(
      id: '5',
      orderNumber: 'HB4546688',
      customerName: 'Fatima Al-Zahra',
      address: 'Palm Jumeirah, Dubai',
      totalAmount: 220.0,
      status: 'completed',
      orderDate: DateTime.now().subtract(const Duration(days: 12)),
    ),
  ];

  static List<MaidOrderModel> get cancelledOrders => [
    MaidOrderModel(
      id: '6',
      orderNumber: 'HB4546689',
      customerName: 'David Wilson',
      address: 'Al Barsha, Dubai',
      totalAmount: 160.0,
      status: 'cancelled',
      orderDate: DateTime.now().subtract(const Duration(days: 1)),
    ),
    MaidOrderModel(
      id: '7',
      orderNumber: 'HB4546690',
      customerName: 'Lisa Chen',
      address: 'Dubai Sports City',
      totalAmount: 140.0,
      status: 'cancelled',
      orderDate: DateTime.now().subtract(const Duration(days: 3)),
    ),
    MaidOrderModel(
      id: '8',
      orderNumber: 'HB4546691',
      customerName: 'Omar Hassan',
      address: 'Deira City Centre Area',
      totalAmount: 190.0,
      status: 'cancelled',
      orderDate: DateTime.now().subtract(const Duration(days: 6)),
    ),
  ];
}