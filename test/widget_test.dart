import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/core/di/injection.dart';
import 'package:notsmith/main.dart';

void main() {
  testWidgets('Notsmith app starts', (WidgetTester tester) async {
    // Configure the plugins used during startup so they don't wait forever
    // for a platform channel that does not exist in the test environment.
    SharedPreferences.setMockInitialValues({});
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    DatabaseHelper.overridePath = ':memory:';

    await configureDependencies();
    await tester.pumpWidget(const NotsmithApp());
    await tester.pump();

    expect(find.text('Notsmith'), findsOneWidget);
  });
}
