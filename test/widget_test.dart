import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:yabanizy/main.dart';

void main() {
  testWidgets('Home page shows the Arabic navigation buttons',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('الهيراغانا'), findsOneWidget);
    expect(find.text('الكاتاكانا'), findsOneWidget);
    expect(find.text('الكانجي'), findsOneWidget);
    expect(find.text('القاموس'), findsOneWidget);
    expect(find.text('الاختبارات'), findsOneWidget);

    // The app is Arabic, so the root direction should be RTL.
    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });
}
