import 'package:flutter/material.dart';

/// Shimmer-style pulsing placeholders shown while the cart loads.
class LoadingCart extends StatefulWidget {
  const LoadingCart({super.key});

  @override
  State<LoadingCart> createState() => _LoadingCartState();
}

class _LoadingCartState extends State<LoadingCart>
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

  Widget _block({double? width, required double height, double radius = 18}) {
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
        for (var i = 0; i < 4; i++) ...[
          _block(height: 88),
          const SizedBox(height: 12),
        ],
        const SizedBox(height: 8),
        _block(height: 68, radius: 16),
        const SizedBox(height: 12),
        _block(height: 150),
      ],
    );
  }
}
