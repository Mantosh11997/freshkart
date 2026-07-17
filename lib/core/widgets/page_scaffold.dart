import 'package:flutter/material.dart';

import 'app_bar.dart';
import 'safe_area_layout.dart';

class PageScaffold extends StatelessWidget {
  const PageScaffold({
    super.key,
    this.title,
    this.actions,
    this.appBar,
    required this.body,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.padding = EdgeInsets.zero,
  });

  /// When null, no app bar is shown.
  final String? title;
  final List<Widget>? actions;

  /// Custom app bar; takes precedence over [title].
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar ??
          (title == null
              ? null
              : FreshKartAppBar(title: title!, actions: actions)),
      body: SafeAreaLayout(padding: padding, child: body),
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
    );
  }
}
