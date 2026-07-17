import 'package:flutter/material.dart';

import '../../data/dummy_categories.dart';
import 'category_tile.dart';

/// Two-column category grid; grows to three columns on wide layouts.
class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key, required this.categories});

  final List<CategoryItem> categories;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth > 600 ? 3 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: 76,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) => _AnimatedGridItem(
            index: index,
            child: CategoryTile(category: categories[index]),
          ),
        );
      },
    );
  }
}

/// Fade + slide entrance, staggered by grid position.
class _AnimatedGridItem extends StatelessWidget {
  const _AnimatedGridItem({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 300 + index * 70),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
