class Product {
  final int id;
  final String name;
  final String category;
  final double price;
  final String icon;
  final double rating;
  final int reviewCount;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.icon,
    this.rating = 4.6,
    this.reviewCount = 56,
  });
}
