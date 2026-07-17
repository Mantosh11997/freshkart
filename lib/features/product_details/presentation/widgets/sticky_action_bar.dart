import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../cart/providers/cart_provider.dart';

/// Sticky bottom bar with the running total and an animated
/// Add to Cart button.
class StickyActionBar extends ConsumerStatefulWidget {
  const StickyActionBar({super.key, required this.total});

  final double total;

  @override
  ConsumerState<StickyActionBar> createState() => _StickyActionBarState();
}

class _StickyActionBarState extends ConsumerState<StickyActionBar> {
  bool _justAdded = false;

  void _addToCart() {
    ref.read(cartCountProvider.notifier).increment();
    setState(() => _justAdded = true);
    Future.delayed(const Duration(milliseconds: 1100), () {
      if (mounted) setState(() => _justAdded = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Total Price',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.textSecondary),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(scale: animation, child: child),
                    ),
                    child: Text(
                      '₹${widget.total.toStringAsFixed(0)}',
                      key: ValueKey(widget.total),
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: _justAdded
                        ? FilledButton.icon(
                            key: const ValueKey('added'),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.freshGreenLight,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: null,
                            icon: const Icon(Icons.check_circle_outline,
                                color: Colors.white),
                            label: const Text(
                              'Added to Cart',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        : FilledButton.icon(
                            key: const ValueKey('add'),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.freshGreen,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: _addToCart,
                            icon: const Icon(
                                Icons.shopping_cart_outlined,
                                size: 20),
                            label: const Text(
                              'Add to Cart',
                              style:
                                  TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
