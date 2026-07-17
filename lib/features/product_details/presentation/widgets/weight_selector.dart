import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Weight option chips (visual only).
class WeightSelector extends StatelessWidget {
  const WeightSelector({
    super.key,
    required this.selected,
    required this.onChanged,
    this.options = const ['250g', '500g', '1kg', '2kg'],
  });

  final String selected;
  final ValueChanged<String> onChanged;
  final List<String> options;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Wrap(
      spacing: 10,
      children: [
        for (final option in options)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              color: option == selected
                  ? AppColors.freshGreen
                  : (isDark ? AppColors.surfaceDark : Colors.white),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: option == selected
                    ? AppColors.freshGreen
                    : (isDark ? Colors.white24 : Colors.black12),
              ),
            ),
            child: InkWell(
              onTap: () => onChanged(option),
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                child: Text(
                  option,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: option == selected
                        ? Colors.white
                        : (isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimary),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
