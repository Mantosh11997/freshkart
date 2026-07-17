import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freshkart/features/home/data/dummy_data.dart';
import 'package:freshkart/features/product_details/presentation/screens/product_details_screen.dart';

const testProduct = Product(
  name: 'Broccoli',
  emoji: '🥦',
  weight: '500 g',
  price: 62,
  oldPrice: 75,
);

Future<void> pumpDetails(WidgetTester tester) async {
  await tester.pumpWidget(
    const ProviderScope(
      child: MaterialApp(home: ProductDetailsScreen(product: testProduct)),
    ),
  );
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  testWidgets('ProductDetailsScreen renders core product info',
      (tester) async {
    await pumpDetails(tester);

    expect(find.text('Broccoli'), findsOneWidget);
    expect(find.text('₹62'), findsWidgets);
    expect(find.text('₹75'), findsOneWidget);
    expect(find.text('17% OFF'), findsOneWidget);
    expect(find.text('In Stock'), findsOneWidget);
    expect(find.text('Add to Cart'), findsOneWidget);
    expect(find.text('Total Price'), findsOneWidget);
  });

  testWidgets('Add to Cart animates to confirmation', (tester) async {
    await pumpDetails(tester);

    await tester.tap(find.text('Add to Cart'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Added to Cart'), findsOneWidget);

    // Reverts back after the confirmation delay.
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Add to Cart'), findsOneWidget);
  });
}
