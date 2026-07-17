import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freshkart/features/checkout/presentation/screens/checkout_screen.dart';
import 'package:freshkart/features/checkout/presentation/screens/order_success_screen.dart';

void main() {
  testWidgets('CheckoutScreen renders address, ETA, and sticky place order',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CheckoutScreen()));
    await tester.pump(const Duration(milliseconds: 1000));

    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('Deliver to'), findsOneWidget);
    expect(find.text('Change Address'), findsOneWidget);
    expect(find.text('15–20 minutes'), findsOneWidget);
    expect(find.text('Place Order'), findsOneWidget);
    expect(find.text('₹142'), findsWidgets);
  });

  testWidgets('OrderSuccessScreen shows confirmation and actions',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: OrderSuccessScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Order Placed Successfully'), findsOneWidget);
    expect(find.text('Arriving in 15–20 minutes'), findsOneWidget);
    expect(find.text('Track Order'), findsOneWidget);
    expect(find.text('Continue Shopping'), findsOneWidget);
  });
}
