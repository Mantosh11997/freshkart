import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freshkart/features/orders/data/dummy_orders.dart';
import 'package:freshkart/features/orders/presentation/screens/order_details_screen.dart';
import 'package:freshkart/features/orders/presentation/screens/orders_screen.dart';

Future<void> pumpOrders(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: OrdersScreen()));
  // Let the simulated fetch resolve and entry animations play.
  await tester.pump(const Duration(milliseconds: 800));
  await tester.pump(const Duration(milliseconds: 800));
}

void main() {
  testWidgets('OrdersScreen shows skeleton, then tabbed order list',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: OrdersScreen()));
    expect(find.text('#FK102345'), findsNothing);

    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('My Orders'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Ongoing'), findsOneWidget);
    expect(find.text('#FK102345'), findsOneWidget);
    expect(find.text('Out for Delivery'), findsOneWidget);
    expect(find.text('View Details'), findsWidgets);
    expect(find.text('Reorder'), findsWidgets);
  });

  testWidgets('OrderDetailsScreen renders timeline, items, and invoice',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: OrderDetailsScreen(order: DummyOrders.orders.first),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Order Details'), findsOneWidget);
    expect(find.text('#FK102345'), findsOneWidget);
    expect(find.text('Preparing'), findsOneWidget);
    expect(find.text('Packed'), findsOneWidget);
    expect(find.text('Delivered'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Download Invoice'), 200,
        scrollable: find.byType(Scrollable).first);
    expect(find.text('Download Invoice'), findsOneWidget);
    expect(find.text('Paid via UPI'), findsOneWidget);
  });
}
