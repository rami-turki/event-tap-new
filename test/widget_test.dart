// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:event_tap/core/di/injection_container.dart';
import 'package:event_tap/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await init();
  });

  testWidgets('Login page shows sign in', (WidgetTester tester) async {
    await tester.pumpWidget(const EventTapApp());
    await tester.pumpAndSettle();

    expect(find.text('Event Tap'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}
