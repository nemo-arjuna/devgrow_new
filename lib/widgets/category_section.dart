import 'package:flutter/material.dart';
import 'category_item_new.dart'; // Pastikan import yang benar

class CategorySection extends StatelessWidget {
  final String selectedCategory;
  final Function(String) onCategorySelected;

  const CategorySection({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final List<Map<String, dynamic>> categories = const [
    {
      'id': 'practical',
      'title': 'Practical',
      'subtitle': '110+ Practical',
      'image': 'assets/images/practical.png',
      'color': Color(0xFFE3F2FD),
    },
    {
      'id': 'practical',
      'title': 'Practical',
      'subtitle': '110+ Practical',
      'image': 'assets/images/practical.png',
      'color': Color(0xFFE3F2FD),
    },
    {
      'id': 'practical',
      'title': 'Practical',
      'subtitle': '110+ Practical',
      'image': 'assets/images/practical.png',
      'color': Color(0xFFE3F2FD),
    },
    {
      'id': 'practical',
      'title': 'Practical',
      'subtitle': '110+ Practical',
      'image': 'assets/images/practical.png',
      'color': Color(0xFFE3F2FD),
    },
    // ... categories lainnya
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return CategoryItem(
          title: category['title'],
          subtitle: category['subtitle'],
          image: category['image'],
          backgroundColor: category['color'],
          isSelected: selectedCategory == category['id'],
          onTap: () => onCategorySelected(category['id']),
        );
      },
    );
  }
}