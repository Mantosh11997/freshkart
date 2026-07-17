import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/page_scaffold.dart';
import '../../data/dummy_cart.dart';
import '../widgets/cart_error.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/checkout_button.dart';
import '../widgets/coupon_card.dart';
import '../widgets/delivery_info_card.dart';
import '../widgets/empty_cart.dart';
import '../widgets/loading_cart.dart';
import '../widgets/price_summary_card.dart';

enum _CartStatus { loading, ready, error }

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  _CartStatus _status = _CartStatus.loading;
  late List<CartItem> _items;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _status = _CartStatus.loading);
    // Simulated fetch; replaced by real cart state in a later phase.
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() {
      _items = List.of(DummyCart.items);
      _status = _CartStatus.ready;
    });
  }

  void _removeItem(CartItem item) {
    setState(() => _items.remove(item));
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'My Cart',
      body: switch (_status) {
        _CartStatus.loading => const LoadingCart(),
        _CartStatus.error => CartError(onRetry: _load),
        _CartStatus.ready =>
          _items.isEmpty ? const EmptyCart() : _buildCart(context),
      },
    );
  }

  Widget _buildCart(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Cap content width on tablets; full width on phones.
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
                      for (final (index, item) in _items.indexed) ...[
                        _AnimatedCartItem(
                          index: index,
                          child: Dismissible(
                            key: ValueKey(item.name),
                            direction: DismissDirection.endToStart,
                            onDismissed: (_) => _removeItem(item),
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              decoration: BoxDecoration(
                                color: AppColors.secondaryRed
                                    .withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: const Icon(Icons.delete_outline,
                                  color: Colors.white),
                            ),
                            child: CartItemCard(
                              item: item,
                              onRemove: () => _removeItem(item),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      const SizedBox(height: 4),
                      const CouponCard(),
                      const SizedBox(height: 12),
                      const DeliveryInfoCard(),
                      const SizedBox(height: 12),
                      const PriceSummaryCard(
                        subtotal: DummyCart.subtotal,
                        discount: DummyCart.discount,
                        deliveryFee: DummyCart.deliveryFee,
                        platformFee: DummyCart.platformFee,
                        total: DummyCart.total,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Sticky checkout bar.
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
                      child: CheckoutButton(
                        total: DummyCart.total,
                        onPressed: () => context.push('/checkout'),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Fade + slide entrance, staggered per cart row.
class _AnimatedCartItem extends StatelessWidget {
  const _AnimatedCartItem({required this.index, required this.child});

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
