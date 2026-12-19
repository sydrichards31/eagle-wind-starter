// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:eagle_wind_starter/modules/root.dart';
import 'package:eagle_wind_starter/services/service_registrar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows the component showcase as the initial screen', (
    WidgetTester tester,
  ) async {
    await ServiceRegistrar.init();
    await tester.pumpWidget(const Root());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Component Showcase'), findsOneWidget);
    expect(find.text('Buttons'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Eagle');
    await tester.pump();

    expect(find.text('Hello, Eagle!'), findsOneWidget);
  });
}
