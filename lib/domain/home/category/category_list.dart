class Restaurant {
  final String name;
  final String imageUrl;
  final String description;
  final double rating;
  final String priceRange;
  final List<String> cuisines;

  Restaurant({
    required this.name,
    required this.imageUrl,
    required this.description,
    required this.rating,
    required this.priceRange,
    required this.cuisines,
  });
}

// Dummy Data Model
class RestaurantItem {
  final String id;
  final String name;
  final String imageUrl;
  final String type;
  final String price;

  RestaurantItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.type,
    required this.price,
  });
}
