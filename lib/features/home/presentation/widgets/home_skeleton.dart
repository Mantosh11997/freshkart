import 'package:flutter/material.dart';

/// Pulsing skeleton placeholders shown while home content loads.
class HomeSkeleton extends StatefulWidget {
  const HomeSkeleton({super.key});

  @override
  State<HomeSkeleton> createState() => _HomeSkeletonState();
}

class _HomeSkeletonState extends State<HomeSkeleton>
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

  Widget _block({double? width, required double height, double radius = 12}) {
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
        _block(height: 140, radius: 16),
        const SizedBox(height: 20),
        _block(width: 140, height: 20),
        const SizedBox(height: 12),
        Row(
          children: List.generate(
            4,
            (index) => Padding(
              padding: const EdgeInsets.only(right: 10),
              child: _block(width: 64, height: 64, radius: 16),
            ),
          ),
        ),
        const SizedBox(height: 20),
        _block(width: 120, height: 20),
        const SizedBox(height: 12),
        Row(
          children: List.generate(
            3,
            (index) => Padding(
              padding: const EdgeInsets.only(right: 12),
              child: _block(width: 150, height: 180, radius: 16),
            ),
          ),
        ),
      ],
    );
  }
}
