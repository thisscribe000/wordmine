import 'package:flutter_test/flutter_test.dart';
import 'package:wordmine/main.dart';

void main() {
  testWidgets('App renders onboarding screen', (WidgetTester tester) async {
    await tester.pumpWidget(const WordMineApp());
    expect(find.text('Next'), findsOneWidget);
  });
}
