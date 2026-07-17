import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/page_scaffold.dart';
import '../../data/dummy_orders.dart';
import '../widgets/order_card.dart';
import '../widgets/orders_states.dart';
import '../widgets/orders_tab_selector.dart';

enum _OrdersStatus { loading, ready, empty, error }

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  _OrdersStatus _status = _OrdersStatus.loading;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _status = _OrdersStatus.loading);
    // Simulated fetch; replaced by a real repository in a later phase.
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _status = DummyOrders.orders.isEmpty
        ? _OrdersStatus.empty
        : _OrdersStatus.ready);
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'My Orders',
      body: switch (_status) {
        _OrdersStatus.loading => const LoadingOrders(),
        _OrdersStatus.empty => const EmptyOrders(),
        _OrdersStatus.error => OrdersError(onRetry: _load),
        _OrdersStatus.ready => LayoutBuilder(
            builder: (context, constraints) {
              final maxWidth = constraints.maxWidth > 700
                  ? 640.0
                  : constraints.maxWidth;
              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    children: [
                      const _AnimatedSection(
                          index: 0, child: OrdersTabSelector()),
                      const SizedBox(height: 16),
                      for (final (index, order)
                          in DummyOrders.orders.indexed) ...[
                        _AnimatedSection(
                          index: index + 1,
                          child: OrderCard(
                            order: order,
                            onViewDetails: () => context
                                .push('/order-details', extra: order),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
      },
    );
  }
}

/// Fade + slide entrance, staggered per card.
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
