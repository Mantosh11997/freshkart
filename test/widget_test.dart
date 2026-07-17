import 'package:flutter_test/flutter_test.dart';

import 'package:freshkart/main.dart';

void main() {
  testWidgets('Home page renders FreshKart welcome', (WidgetTester tester) async {
    await tester.pumpWidget(const FreshKartApp());

    expect(find.text('Welcome to FreshKart'), findsOneWidget);
    expect(find.text('Fresh groceries, delivered fast.'), findsOneWidget);
  });
}
