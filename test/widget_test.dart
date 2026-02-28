import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_technical_test/app.dart';
import 'package:flutter_technical_test/core/di/injector.dart';

void main() {
  testWidgets('shows login screen on startup', (WidgetTester tester) async {
    await configureDependencies();
    await tester.pumpWidget(const CollaborationApp());

    expect(find.text('Task Collaboration'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
