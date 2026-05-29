import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oil_pnl_calculator/main.dart';

void main() {
  testWidgets('renders tabs and oil calculator screen', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(OilPnlApp(preferences: preferences));

    expect(find.text('Oil P&L Calculator'), findsOneWidget);
    expect(find.text('Kapci rate (per 20kg)'), findsOneWidget);
    expect(find.text('Oil rate per kg'), findsOneWidget);
    expect(find.text('Cake rate per kg'), findsOneWidget);
    expect(find.text('Peanut'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
