import 'package:flutter_test/flutter_test.dart';
import 'package:notsmith/main.dart';

void main() {
  testWidgets('Notsmith app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const NotsmithApp());
    expect(find.text('Home'), findsOneWidget);
  });
}
