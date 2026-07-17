import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class CategoryItem {
  const CategoryItem({
    required this.name,
    required this.emoji,
    required this.color,
  });

  final String name;

  /// Placeholder for the category image until real assets are added
  /// under assets/images/.
  final String emoji;
  final Color color;
}

class DummyCategories {
  DummyCategories._();

  static const List<CategoryItem> all = [
    CategoryItem(name: 'Vegetables', emoji: '🥦', color: AppColors.freshGreen),
    CategoryItem(name: 'Leafy Greens', emoji: '🥬', color: AppColors.freshGreenLight),
    CategoryItem(name: 'Root Vegetables', emoji: '🥕', color: AppColors.secondaryOrange),
    CategoryItem(name: 'Organic', emoji: '🌱', color: AppColors.freshGreenDark),
    CategoryItem(name: 'Seasonal', emoji: '🎃', color: AppColors.secondaryYellow),
    CategoryItem(name: 'Herbs', emoji: '🌿', color: AppColors.freshGreen),
    CategoryItem(name: 'Exotic', emoji: '🥑', color: AppColors.secondaryBlue),
    CategoryItem(name: 'Salads', emoji: '🥗', color: AppColors.secondaryRed),
  ];

  static const CategoryItem featured = CategoryItem(
    name: 'Organic',
    emoji: '🌱',
    color: AppColors.freshGreen,
  );
}
