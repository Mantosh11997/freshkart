import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/dummy_orders.dart';

/// Vertical order-progress timeline (UI only).
class DeliveryStatusTimeline extends StatelessWidget {
  const DeliveryStatusTimeline({super.key, required this.status});

  final OrderStatus status;

  static const _steps = [
    (OrderStatus.preparing, Icons.soup_kitchen_outlined),
    (OrderStatus.packed, Icons.inventory_2_outlined),
    (OrderStatus.outForDelivery, Icons.delivery_dining_outlined),
    (OrderStatus.delivered, Icons.check_circle_outline),
  ];

  int get _activeIndex => switch (status) {
        OrderStatus.preparing => 0,
        OrderStatus.packed => 1,
        OrderStatus.outForDelivery => 2,
        OrderStatus.delivered => 3,
        OrderStatus.cancelled => -1,
      };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Status',
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 14),
          if (status == OrderStatus.cancelled)
            Row(
              children: [
                const Icon(Icons.cancel_outlined,
                    size: 20, color: AppColors.secondaryRed),
                const SizedBox(width: 10),
                Text(
                  'This order was cancelled.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            )
          else
            for (final (index, step) in _steps.indexed)
              _TimelineStep(
                icon: step.$2,
                label: step.$1.label,
                done: index <= _activeIndex,
                isCurrent: index == _activeIndex,
                isLast: index == _steps.length - 1,
              ),
        ],
      ),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.icon,
    required this.label,
    required this.done,
    required this.isCurrent,
    required this.isLast,
  });

  final IconData icon;
  final String label;
  final bool done;
  final bool isCurrent;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final color = done ? AppColors.freshGreen : AppColors.textSecondary;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: done
                      ? AppColors.freshGreen.withValues(alpha: 0.12)
                      : AppColors.textSecondary.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 16, color: color),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    color: done
                        ? AppColors.freshGreen.withValues(alpha: 0.4)
                        : AppColors.textSecondary.withValues(alpha: 0.15),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Padding(
            padding: EdgeInsets.only(top: 5, bottom: isLast ? 0 : 22),
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight:
                        isCurrent ? FontWeight.w800 : FontWeight.w500,
                    color: done
                        ? null
                        : AppColors.textSecondary.withValues(alpha: 0.8),
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
