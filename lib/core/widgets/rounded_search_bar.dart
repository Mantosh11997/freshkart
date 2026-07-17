import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Decorative rounded search bar (UI only, no input handling yet).
class RoundedSearchBar extends StatelessWidget {
  const RoundedSearchBar({
    super.key,
    required this.hint,
    this.showMic = false,
  });

  final String hint;
  final bool showMic;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          const Icon(Icons.search, color: AppColors.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              hint,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.textSecondary),
            ),
          ),
          if (showMic)
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.mic_none, color: AppColors.freshGreen),
              tooltip: 'Voice search',
            ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
