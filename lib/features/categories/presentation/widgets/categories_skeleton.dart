import 'package:flutter/material.dart';

/// Pulsing placeholders shown while the category list loads.
class CategoriesSkeleton extends StatefulWidget {
  const CategoriesSkeleton({super.key});

  @override
  State<CategoriesSkeleton> createState() => _CategoriesSkeletonState();
}

class _CategoriesSkeletonState extends State<CategoriesSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _block({double? width, required double height, double radius = 16}) {
    final base = Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black;
    return FadeTransition(
      opacity: Tween(begin: 0.35, end: 0.7).animate(_controller),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: base.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _block(height: 48, radius: 24),
        const SizedBox(height: 16),
        _block(height: 120, radius: 20),
        const SizedBox(height: 20),
        _block(width: 160, height: 20, radius: 8),
        const SizedBox(height: 12),
        for (var row = 0; row < 3; row++) ...[
          Row(
            children: [
              Expanded(child: _block(height: 72)),
              const SizedBox(width: 12),
              Expanded(child: _block(height: 72)),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
