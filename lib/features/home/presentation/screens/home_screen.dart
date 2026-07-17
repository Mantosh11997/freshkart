import 'package:flutter/material.dart';

import '../../../../core/widgets/bottom_navigation.dart';
import '../../../../core/widgets/page_scaffold.dart';
import '../../../cart/presentation/screens/cart_screen.dart';
import '../../../categories/presentation/screens/categories_screen.dart';
import '../../../orders/presentation/screens/orders_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../widgets/floating_cart_button.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_tab_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.title = 'FreshKart'});

  final String title;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  static const List<Widget> _tabs = [
    HomeTabView(),
    CategoriesScreen(),
    CartScreen(),
    OrdersScreen(),
    ProfileScreen(),
  ];

  static const List<String> _tabTitles = [
    'FreshKart',
    'Categories',
    'Cart',
    'Orders',
    'Profile',
  ];

  bool get _isHomeTab => _currentIndex == 0;

  /// Tabs whose screen brings its own PageScaffold (and app bar).
  bool get _tabHasOwnScaffold =>
      _currentIndex == 1 || _currentIndex == 2 || _currentIndex == 4;

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      appBar: _isHomeTab ? const HomeAppBar() : null,
      title: _isHomeTab || _tabHasOwnScaffold ? null : _tabTitles[_currentIndex],
      body: _tabs[_currentIndex],
      floatingActionButton: _isHomeTab
          ? FloatingCartButton(
              onPressed: () => setState(() => _currentIndex = 2),
            )
          : null,
      bottomNavigationBar: BottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
