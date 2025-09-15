class VendorData {
  final String logoUrl;
  final String vendorName;
  final String email;
  final String id;

  VendorData({
    required this.logoUrl,
    required this.vendorName,
    required this.email,
    required this.id,
  });
}

class DrawerContent {
  final String icon;
  final String text;
  final String? arrow;

  DrawerContent({required this.icon, required this.text, this.arrow});
}
