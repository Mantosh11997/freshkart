import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class VegCategory {
  const VegCategory({
    required this.name,
    required this.emoji,
    required this.color,
  });

  final String name;
  final String emoji;
  final Color color;
}

class Product {
  const Product({
    required this.name,
    required this.emoji,
    required this.weight,
    required this.price,
    this.oldPrice,
    this.isOrganic = false,
  });

  final String name;
  final String emoji;
  final String weight;
  final double price;
  final double? oldPrice;
  final bool isOrganic;
}

class DummyData {
  DummyData._();

  static const List<VegCategory> categories = [
    VegCategory(name: 'Leafy Greens', emoji: '🥬', color: AppColors.freshGreenLight),
    VegCategory(name: 'Root Veggies', emoji: '🥕', color: AppColors.secondaryOrange),
    VegCategory(name: 'Fruits', emoji: '🍎', color: AppColors.secondaryRed),
    VegCategory(name: 'Exotic', emoji: '🥑', color: AppColors.freshGreen),
    VegCategory(name: 'Herbs', emoji: '🌿', color: AppColors.freshGreenDark),
    VegCategory(name: 'Organic', emoji: '🌱', color: AppColors.secondaryYellow),
  ];

  static const List<Product> freshToday = [
    Product(name: 'Broccoli', emoji: '🥦', weight: '500 g', price: 62, oldPrice: 75),
    Product(name: 'Tomato', emoji: '🍅', weight: '1 kg', price: 38),
    Product(name: 'Spinach', emoji: '🥬', weight: '250 g', price: 24),
    Product(name: 'Cucumber', emoji: '🥒', weight: '500 g', price: 30),
    Product(name: 'Corn', emoji: '🌽', weight: '2 pcs', price: 45),
  ];

  static const List<Product> popular = [
    Product(name: 'Potato', emoji: '🥔', weight: '2 kg', price: 68),
    Product(name: 'Onion', emoji: '🧅', weight: '1 kg', price: 42),
    Product(name: 'Carrot', emoji: '🥕', weight: '500 g', price: 35, oldPrice: 44),
    Product(name: 'Garlic', emoji: '🧄', weight: '200 g', price: 55),
    Product(name: 'Chilli', emoji: '🌶️', weight: '100 g', price: 18),
  ];

  static const List<Product> organic = [
    Product(name: 'Organic Kale', emoji: '🥬', weight: '250 g', price: 89, isOrganic: true),
    Product(name: 'Organic Avocado', emoji: '🥑', weight: '2 pcs', price: 220, isOrganic: true),
    Product(name: 'Organic Beet', emoji: '🍠', weight: '500 g', price: 64, isOrganic: true),
    Product(name: 'Organic Peas', emoji: '🫛', weight: '500 g', price: 78, isOrganic: true),
  ];

  static const List<Product> seasonal = [
    Product(name: 'Pumpkin', emoji: '🎃', weight: '1 kg', price: 48),
    Product(name: 'Sweet Potato', emoji: '🍠', weight: '1 kg', price: 56),
    Product(name: 'Mushroom', emoji: '🍄', weight: '200 g', price: 72, oldPrice: 85),
    Product(name: 'Eggplant', emoji: '🍆', weight: '500 g', price: 32),
  ];

  static const List<Product> bestSellers = [
    Product(name: 'Tomato', emoji: '🍅', weight: '1 kg', price: 38),
    Product(name: 'Potato', emoji: '🥔', weight: '2 kg', price: 68),
    Product(name: 'Capsicum', emoji: '🫑', weight: '500 g', price: 52),
    Product(name: 'Lettuce', emoji: '🥬', weight: '1 pc', price: 46, oldPrice: 58),
  ];

  static const List<Product> recentlyViewed = [
    Product(name: 'Cauliflower', emoji: '🥦', weight: '1 pc', price: 40),
    Product(name: 'Ginger', emoji: '🫚', weight: '200 g', price: 36),
    Product(name: 'Lemon', emoji: '🍋', weight: '250 g', price: 28),
  ];

  static const List<({String title, String subtitle, List<Color> colors})>
      banners = [
    (
      title: 'Fresh Veggies\n30% OFF',
      subtitle: 'On your first order',
      colors: [AppColors.freshGreen, AppColors.freshGreenLight],
    ),
    (
      title: 'Organic Week',
      subtitle: 'Farm-fresh, pesticide free',
      colors: [AppColors.freshGreenDark, AppColors.freshGreen],
    ),
    (
      title: 'Free Delivery',
      subtitle: 'On orders above ₹199',
      colors: [AppColors.secondaryOrange, AppColors.secondaryYellow],
    ),
  ];
}
