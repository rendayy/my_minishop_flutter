import 'package:flutter/material.dart';
import 'category_card.dart';
import '../data/data.dart';

class CategoriesSection extends StatelessWidget {
  final Function(String) onCategoryTap;

  const CategoriesSection({super.key, required this.onCategoryTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Categories',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(CategoryData.categories.length, (index) {
              final category = CategoryData.categories[index];
              return CategoryCard(
                name: category['name'],
                imagePath: category['imagePath'],
                onTap: () => onCategoryTap(category['name']),
              );
            }),
          ),
        ],
      ),
    );
  }
}
