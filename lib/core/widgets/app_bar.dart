import 'package:flutter/material.dart';

class FreshKartAppBar extends StatelessWidget implements PreferredSizeWidget {
  const FreshKartAppBar({
    super.key,
    required this.title,
    this.actions,
    this.centerTitle = false,
  });

  final String title;
  final List<Widget>? actions;
  final bool centerTitle;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      title: Text(title),
      centerTitle: centerTitle,
      actions: actions,
    );
  }
}
