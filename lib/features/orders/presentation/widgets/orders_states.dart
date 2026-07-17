import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/error_state.dart';

class EmptyOrders extends StatelessWidget {
  const EmptyOrders({super.key, this.onStartShopping});

  final VoidCallback? onStartShopping;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 150,
              height: 150,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: AppColors.freshGreen.withValues(alpha: 0.06),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      color: AppColors.freshGreen.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const Text('📦', style: TextStyle(fontSize: 52)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'No orders yet',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'When you place your first order,\nit will show up here.',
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

/// Shimmer-style pulsing placeholders shown while orders load.
class LoadingOrders extends StatefulWidget {
  const LoadingOrders({super.key});

  @override
  State<LoadingOrders> createState() => _LoadingOrdersState();
}

class _LoadingOrdersState extends State<LoadingOrders>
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

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black;
    return ListView(
      padding: const EdgeInsets.all(16),
      physics: const NeverScrollableScrollPhysics(),
      children: [
        FadeTransition(
          opacity: Tween(begin: 0.35, end: 0.7).animate(_controller),
          child: Column(
            children: [
              Container(
                height: 44,
                decoration: BoxDecoration(
                  color: base.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              const SizedBox(height: 16),
              for (var i = 0; i < 3; i++) ...[
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: base.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class OrdersError extends StatelessWidget {
  const OrdersError({super.key, this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return ErrorState(
      title: 'Could not load your orders',
      message: 'Something went wrong on our side. Please try again.',
      onRetry: onRetry,
    );
  }
}
