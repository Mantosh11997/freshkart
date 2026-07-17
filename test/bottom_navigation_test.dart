import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freshkart/features/home/presentation/screens/home_screen.dart';

Future<void> pumpHome(WidgetTester tester) async {
  await tester.pumpWidget(
    const ProviderScope(child: MaterialApp(home: HomeScreen())),
  );
  // Let the simulated fetch resolve and entry animations play.
  await tester.pump(const Duration(milliseconds: 1300));
  await tester.pump(const Duration(milliseconds: 1200));
}

void main() {
  testWidgets('BottomNavigation shows all five tabs', (tester) async {
    await pumpHome(tester);

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('BottomNavigation changes tabs correctly', (tester) async {
    await pumpHome(tester);

    // Home tab shows the storefront.
    expect(find.text('Fresh Today'), findsOneWidget);

    // Categories brings its own scaffold: nav label + its app bar title.
    await tester.tap(find.text('Categories'));
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump(const Duration(milliseconds: 1000));
    expect(find.text('Fresh Today'), findsNothing);
    expect(find.text('Categories'), findsNWidgets(2));
    expect(find.text('Browse by Category'), findsOneWidget);

    // Other labels appear three times after switching: nav bar label,
    // app bar title, and the placeholder body text.

    // Cart also brings its own scaffold titled "My Cart".
    await tester.tap(find.text('Cart').first);
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('My Cart'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);

    // Orders brings its own scaffold titled "My Orders".
    await tester.tap(find.text('Orders').first);
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('My Orders'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget);

    // Profile brings its own scaffold: nav label + its app bar title.
    await tester.tap(find.text('Profile').first);
    await tester.pump(const Duration(milliseconds: 1000));
    expect(find.text('Profile'), findsNWidgets(2));
    expect(find.text('My Orders'), findsOneWidget);

    // Switching back to Home reloads the storefront.
    await tester.tap(find.text('Home'));
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pump(const Duration(milliseconds: 1200));
    expect(find.text('Fresh Today'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });
}
