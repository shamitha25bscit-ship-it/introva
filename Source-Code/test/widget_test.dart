import 'package:flutter_test/flutter_test.dart';
import 'package:introva/main.dart';
import 'package:introva/screens/home_screen.dart';

void main() {
  testWidgets('SplashScreen displays branding and navigates to HomeScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const IntrovaApp());

    expect(find.text('Introva'), findsOneWidget);
    expect(find.text('Introduce yourself with confidence'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2900));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('v1.0.0'), findsOneWidget);
  });
}
