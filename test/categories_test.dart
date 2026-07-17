import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freshkart/features/categories/presentation/screens/categories_screen.dart';

Future<void> pumpCategories(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: CategoriesScreen()));
  // Let the simulated fetch resolve and entry animations play.
  await tester.pump(const Duration(milliseconds: 900));
  await tester.pump(const Duration(milliseconds: 1000));
}

void main() {
  testWidgets('CategoriesScreen shows skeleton, then content',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CategoriesScreen()));
    expect(find.text('Browse by Category'), findsNothing);

    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump(const Duration(milliseconds: 1000));
    expect(find.text('Browse by Category'), findsOneWidget);
  });

  testWidgets('CategoriesScreen renders header pieces and grid',
      (tester) async {
    await pumpCategories(tester);

    expect(find.text('Categories'), findsOneWidget); // app bar title
    expect(find.text('Search categories'), findsOneWidget);
    expect(find.text('Featured'), findsOneWidget);
    expect(find.text('Vegetables'), findsOneWidget);
    expect(find.text('Leafy Greens'), findsOneWidget);
  });
}
