import 'package:flutter/material.dart';

import '../../../../core/widgets/page_scaffold.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageScaffold(
      title: 'Forgot Password',
      body: SizedBox.shrink(),
    );
  }
}
