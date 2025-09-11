class ProductVariant {
  String name;
  double price;
  bool isAvailable;

  ProductVariant({
    required this.name,
    required this.price,
    required this.isAvailable,
  });
}
class OrderItem {
  final String name;
  final String quantity;
  final String price;
  bool isSelected;

  OrderItem({
    required this.name,
    required this.quantity,
    required this.price,
    this.isSelected = false,
  });
}
