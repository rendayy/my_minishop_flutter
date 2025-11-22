import 'package:flutter/material.dart';
import '../widgets/header_banner.dart';
import '../widgets/search_bar.dart' as custom_search;
import '../widgets/categories_section.dart';
import '../widgets/promo_banner.dart';
import 'product_list_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _onCategoryTap(BuildContext context, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductListPage(category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 8),
            const HeaderBanner(title: 'JasukeRRA'),
            const SizedBox(height: 8),
            const custom_search.SearchBar(hintText: 'Cari Makanan...'),
            const SizedBox(height: 16),
            CategoriesSection(
              onCategoryTap: (category) => _onCategoryTap(context, category),
            ),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Top Offers',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            PromoBanner(
              title: 'Jagung Bakar',
              description:
                  'Jagung bakar premium dengan bumbu rempah pilihan, tekstur lembut dan gurih.',
              rating: 5.0,
              reviewCount: 128,
              price: 45000,
              imagePath: 'assets/images/promo2.png',
              backgroundColor: const Color(0xFFFFEFD8),
            ),
            const SizedBox(height: 12),
            PromoBanner(
              title: 'Popcorn Caramel',
              description:
                  'Popcorn renyah dengan lapisan caramel manis yang lezat.',
              rating: 4.8,
              reviewCount: 95,
              price: 35000,
              imagePath: 'assets/images/promo1.png',
              backgroundColor: const Color(0xFFFFEFD8),
            ),
            const SizedBox(height: 12),
            PromoBanner(
              title: 'Telo Goreng',
              description:
                  'Telo goreng renyah dengan sambel pedas yang menggugah selera.',
              rating: 4.9,
              reviewCount: 156,
              price: 30000,
              imagePath: 'assets/images/promo3.jpg',
              backgroundColor: const Color(0xFFFFEFD8),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
