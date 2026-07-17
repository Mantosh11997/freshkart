import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Animated segmented tabs (visual only — no filtering yet).
class OrdersTabSelector extends StatefulWidget {
  const OrdersTabSelector({super.key});

  @override
  State<OrdersTabSelector> createState() => _OrdersTabSelectorState();
}

class _OrdersTabSelectorState extends State<OrdersTabSelector> {
  int _selected = 0;

  static const _tabs = ['All', 'Ongoing', 'Delivered', 'Cancelled'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          for (final (index, tab) in _tabs.indexed)
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selected = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: BoxDecoration(
                    color: _selected == index
                        ? AppColors.freshGreen
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Text(
                    tab,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _selected == index
                          ? Colors.white
                          : (isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondary),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
