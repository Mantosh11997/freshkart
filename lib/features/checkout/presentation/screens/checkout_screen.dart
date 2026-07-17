import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/page_scaffold.dart';
import '../../data/dummy_checkout.dart';
import '../widgets/bill_details_card.dart';
import '../widgets/coupon_section.dart';
import '../widgets/delivery_address_card.dart';
import '../widgets/delivery_instructions_chips.dart';
import '../widgets/delivery_time_card.dart';
import '../widgets/order_item.dart';
import '../widgets/order_notes_field.dart';
import '../widgets/order_summary_card.dart';
import '../widgets/payment_method_card.dart';
import '../widgets/place_order_button.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Checkout',
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth =
              constraints.maxWidth > 700 ? 640.0 : constraints.maxWidth;
          return Column(
            children: [
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                      children: [
                        const _AnimatedSection(
                          index: 0,
                          child: DeliveryAddressCard(
                            label: DummyCheckout.addressLabel,
                            address: DummyCheckout.address,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const _AnimatedSection(
                          index: 1,
                          child: DeliveryTimeCard(eta: DummyCheckout.eta),
                        ),
                        const SizedBox(height: 12),
                        _AnimatedSection(
                          index: 2,
                          child: OrderSummaryCard(
                            totalItems: DummyCheckout.items.length,
                            totalAmount: DummyCheckout.grandTotal,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _AnimatedSection(
                          index: 3,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? AppColors.surfaceDark
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Order Summary',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(
                                          fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 12),
                                for (final line in DummyCheckout.items) ...[
                                  OrderItem(line: line),
                                  if (line != DummyCheckout.items.last)
                                    const Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 10),
                                      child: Divider(height: 1),
                                    ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const _AnimatedSection(
                            index: 4, child: CouponSection()),
                        const SizedBox(height: 12),
                        const _AnimatedSection(
                            index: 5, child: OrderNotesField()),
                        const SizedBox(height: 16),
                        _AnimatedSection(
                          index: 6,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Delivery Instructions',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 10),
                              const DeliveryInstructionsChips(),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        const _AnimatedSection(
                            index: 7, child: PaymentMethodCard()),
                        const SizedBox(height: 12),
                        const _AnimatedSection(
                            index: 8, child: BillDetailsCard()),
                      ],
                    ),
                  ),
                ),
              ),
              // Sticky place-order bar.
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: maxWidth),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                        child: PlaceOrderButton(
                          total: DummyCheckout.grandTotal,
                          onPressed: () => context.push('/order-success'),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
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
