import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freshkart/features/cart/presentation/screens/cart_screen.dart';

Future<void> pumpCart(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: CartScreen()));
  // Let the simulated fetch resolve and entry animations play.
  await tester.pump(const Duration(milliseconds: 800));
  await tester.pump(const Duration(milliseconds: 800));
}

void main() {
  testWidgets('CartScreen shows skeleton, then items and sticky checkout',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CartScreen()));
    expect(find.text('Broccoli'), findsNothing);

    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('My Cart'), findsOneWidget);
    expect(find.text('Broccoli'), findsOneWidget);
    expect(find.text('Proceed to Checkout'), findsOneWidget);
  });

  testWidgets('Quantity selector updates its count', (tester) async {
    await pumpCart(tester);

    final addButtons = find.byIcon(Icons.add);
    await tester.tap(addButtons.first);
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('Swiping a cart item removes it', (tester) async {
    await pumpCart(tester);

    expect(find.text('Broccoli'), findsOneWidget);
    await tester.drag(find.text('Broccoli'), const Offset(-600, 0));
    await tester.pumpAndSettle();

    expect(find.text('Broccoli'), findsNothing);
  });
}
