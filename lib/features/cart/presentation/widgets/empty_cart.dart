import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key, this.onStartShopping});

  final VoidCallback? onStartShopping;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Layered-circle illustration with a floating basket.
            SizedBox(
              width: 160,
              height: 160,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      color: AppColors.freshGreen.withValues(alpha: 0.06),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 116,
                    height: 116,
                    decoration: BoxDecoration(
                      color: AppColors.freshGreen.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const Text('🧺', style: TextStyle(fontSize: 56)),
                  Positioned(
                    top: 22,
                    right: 28,
                    child: Text('🥕',
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.black.withValues(alpha: 0.8))),
                  ),
                  const Positioned(
                    bottom: 26,
                    left: 24,
                    child: Text('🍅', style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Your cart is empty',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'Fresh vegetables are waiting —\nadd something you love.',
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.freshGreen,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: onStartShopping ?? () {},
              icon: const Icon(Icons.storefront_outlined, size: 18),
              label: const Text('Start Shopping'),
            ),
          ],
        ),
      ),
    );
  }
}
