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
  testWidgets('Home tab renders the storefront sections', (tester) async {
    await pumpHome(tester);

    expect(find.text('Search vegetables'), findsOneWidget);
    expect(find.text('Shop by Category'), findsOneWidget);
    expect(find.text('Fresh Today'), findsOneWidget);

    // Dispose the tree so the carousel auto-scroll timer is cancelled.
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Home shows loading skeleton before content', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: HomeScreen())),
    );

    expect(find.text('Fresh Today'), findsNothing);

    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pump(const Duration(milliseconds: 1200));
    expect(find.text('Fresh Today'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });
}
