import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:freshkart/features/profile/presentation/screens/profile_screen.dart';

void main() {
  testWidgets('ProfileScreen renders header, stats, and menu',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));
    await tester.pump(const Duration(milliseconds: 1000));

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Mantosh'), findsOneWidget);
    expect(find.text('+91 98765 43210'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget);
    expect(find.text('Wishlist'), findsWidgets);
    expect(find.text('My Orders'), findsOneWidget);
  });

  testWidgets('ProfileScreen shows logout and delete account actions',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));
    await tester.pump(const Duration(milliseconds: 1000));

    await tester.scrollUntilVisible(find.text('Delete Account'), 200,
        scrollable: find.byType(Scrollable).first);

    expect(find.text('Logout'), findsOneWidget);
    expect(find.text('Delete Account'), findsOneWidget);
  });
}
