import '../models/product.dart';

class CategoryData {
  static const List<Map<String, dynamic>> categories = [
    {'id': 1, 'name': 'Jagung', 'imagePath': 'assets/images/jagung.jpg'},
    {'id': 2, 'name': 'Popcorn', 'imagePath': 'assets/images/popcorn.jpg'},
    {'id': 3, 'name': 'Telo', 'imagePath': 'assets/images/telo.jpg'},
  ];
}

class ProductData {
  static List<Product> getProductsByCategory(String category) {
    return getAllProducts().where((p) => p.category == category).toList();
  }

  static List<Product> getAllProducts() {
    return [
      // Jagung Products
      Product(
        id: 1,
        name: 'Jagung Bakar',
        category: 'Jagung',
        price: 15.99,
        icon: '🌽',
        rating: 4.5,
        reviewCount: 42,
      ),
      Product(
        id: 2,
        name: 'Jagung Rebus',
        category: 'Jagung',
        price: 12.99,
        icon: '🌽',
        rating: 4.7,
        reviewCount: 68,
      ),
      Product(
        id: 3,
        name: 'Jagung Goreng',
        category: 'Jagung',
        price: 18.99,
        icon: '🌽',
        rating: 4.8,
        reviewCount: 95,
      ),
      Product(
        id: 4,
        name: 'Jagung Muda',
        category: 'Jagung',
        price: 14.99,
        icon: '🌽',
        rating: 4.3,
        reviewCount: 28,
      ),
      // Popcorn Products
      Product(
        id: 5,
        name: 'Popcorn Asin',
        category: 'Popcorn',
        price: 19.99,
        icon: '🍿',
        rating: 4.6,
        reviewCount: 156,
      ),
      Product(
        id: 6,
        name: 'Popcorn Manis',
        category: 'Popcorn',
        price: 22.99,
        icon: '🍿',
        rating: 4.7,
        reviewCount: 234,
      ),
      Product(
        id: 7,
        name: 'Popcorn Caramel',
        category: 'Popcorn',
        price: 24.99,
        icon: '🍿',
        rating: 4.4,
        reviewCount: 87,
      ),
      Product(
        id: 8,
        name: 'Popcorn Pedas',
        category: 'Popcorn',
        price: 21.99,
        icon: '🍿',
        rating: 4.5,
        reviewCount: 112,
      ),
      // Telo Products
      Product(
        id: 9,
        name: 'Telo Goreng',
        category: 'Telo',
        price: 16.99,
        icon: '🥔',
        rating: 4.6,
        reviewCount: 76,
      ),
      Product(
        id: 10,
        name: 'Telo Rebus',
        category: 'Telo',
        price: 13.99,
        icon: '🥔',
        rating: 4.5,
        reviewCount: 103,
      ),
      Product(
        id: 11,
        name: 'Telo Renyah',
        category: 'Telo',
        price: 19.99,
        icon: '🥔',
        rating: 4.7,
        reviewCount: 189,
      ),
      Product(
        id: 12,
        name: 'Telo Pedas',
        category: 'Telo',
        price: 17.99,
        icon: '🥔',
        rating: 4.2,
        reviewCount: 45,
      ),
    ];
  }
}
