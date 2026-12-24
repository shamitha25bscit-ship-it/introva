import 'package:flutter_test/flutter_test.dart';
import 'package:introva/main.dart';

void main() {
  testWidgets('HomeScreen displays app info', (WidgetTester tester) async {
    await tester.pumpWidget(const IntrovaApp());

    expect(find.text('Introva'), findsWidgets);
    expect(find.text('v1.0.0'), findsOneWidget);
  });
}
