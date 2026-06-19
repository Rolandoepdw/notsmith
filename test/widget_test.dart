import 'package:flutter_test/flutter_test.dart';
import 'package:notsmith/core/di/injection.dart';
import 'package:notsmith/main.dart';

void main() {
  testWidgets('Notsmith app starts', (WidgetTester tester) async {
    await configureDependencies();
    await tester.pumpWidget(const NotsmithApp());
    await tester.pump();
    expect(find.text('Home'), findsOneWidget);
  });
}
