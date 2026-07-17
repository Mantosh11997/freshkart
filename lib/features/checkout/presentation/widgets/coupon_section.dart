import 'package:flutter/material.dart';

import '../../../cart/presentation/widgets/coupon_card.dart';

/// Coupon entry point on the checkout page (UI only).
class CouponSection extends StatelessWidget {
  const CouponSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const CouponCard(
      label: 'Apply Coupon',
      hint: 'FRESH20 saves you ₹20 on this order',
    );
  }
}
