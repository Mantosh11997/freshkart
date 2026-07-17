import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/page_scaffold.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_item.dart';
import '../widgets/profile_stat_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? AppColors.surfaceDark : Colors.white;
    return PageScaffold(
      title: 'Profile',
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth =
              constraints.maxWidth > 700 ? 640.0 : constraints.maxWidth;
          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                children: [
                  const _AnimatedSection(
                    index: 0,
                    child: ProfileHeader(
                      name: 'Mantosh',
                      mobile: '+91 98765 43210',
                    ),
                  ),
                  const SizedBox(height: 12),
                  const _AnimatedSection(
                    index: 1,
                    child: Row(
                      children: [
                        Expanded(
                          child: ProfileStatCard(
                            value: '12',
                            label: 'Orders',
                            icon: Icons.receipt_long_outlined,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: ProfileStatCard(
                            value: '8',
                            label: 'Wishlist',
                            icon: Icons.favorite_border,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: ProfileStatCard(
                            value: '3',
                            label: 'Saved Addresses',
                            icon: Icons.location_on_outlined,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _AnimatedSection(
                    index: 2,
                    child: _MenuGroup(
                      color: cardColor,
                      title: 'My Account',
                      children: const [
                        ProfileMenuItem(
                          icon: Icons.receipt_long_outlined,
                          label: 'My Orders',
                        ),
                        ProfileMenuItem(
                          icon: Icons.favorite_border,
                          label: 'Wishlist',
                        ),
                        ProfileMenuItem(
                          icon: Icons.location_on_outlined,
                          label: 'Saved Addresses',
                        ),
                        ProfileMenuItem(
                          icon: Icons.credit_card,
                          label: 'Payment Methods',
                        ),
                        ProfileMenuItem(
                          icon: Icons.notifications_outlined,
                          label: 'Notifications',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  _AnimatedSection(
                    index: 3,
                    child: _MenuGroup(
                      color: cardColor,
                      title: 'More',
                      children: const [
                        ProfileMenuItem(
                          icon: Icons.help_outline,
                          label: 'Help & Support',
                        ),
                        ProfileMenuItem(
                          icon: Icons.info_outline,
                          label: 'About Farm to Home',
                        ),
                        ProfileMenuItem(
                          icon: Icons.privacy_tip_outlined,
                          label: 'Privacy Policy',
                        ),
                        ProfileMenuItem(
                          icon: Icons.description_outlined,
                          label: 'Terms & Conditions',
                        ),
                        ProfileMenuItem(
                          icon: Icons.settings_outlined,
                          label: 'Settings',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  _AnimatedSection(
                    index: 4,
                    child: SizedBox(
                      height: 50,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.secondaryRed,
                          side: const BorderSide(
                              color: AppColors.secondaryRed),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {},
                        icon: const Icon(Icons.logout, size: 18),
                        label: const Text(
                          'Logout',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _AnimatedSection(
                    index: 5,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor:
                            AppColors.secondaryRed.withValues(alpha: 0.8),
                      ),
                      onPressed: () {},
                      child: const Text(
                        'Delete Account',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Center(
                    child: Text(
                      'Farm to Home v1.0.0',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MenuGroup extends StatelessWidget {
  const _MenuGroup({
    required this.title,
    required this.children,
    required this.color,
  });

  final String title;
  final List<Widget> children;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 2, 4, 6),
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }
}

/// Fade + slide entrance, staggered per section.
class _AnimatedSection extends StatelessWidget {
  const _AnimatedSection({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 280 + index * 70),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 18 * (1 - value)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
