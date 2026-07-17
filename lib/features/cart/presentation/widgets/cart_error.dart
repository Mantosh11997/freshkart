import 'package:flutter/material.dart';

import '../../../../core/widgets/error_state.dart';

class CartError extends StatelessWidget {
  const CartError({super.key, this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return ErrorState(
      title: 'Could not load your cart',
      message: 'Something went wrong on our side. Please try again.',
      onRetry: onRetry,
    );
  }
}
