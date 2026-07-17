import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class DeliverySavingsCard extends StatelessWidget {
  const DeliverySavingsCard({super.key, required this.savings});

  final double savings;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.freshGreen.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.freshGreen.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.celebration_outlined,
              size: 20, color: AppColors.freshGreen),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'You saved ₹${savings.toStringAsFixed(0)} on this order.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.freshGreen,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
