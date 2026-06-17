import 'package:injectable/injectable.dart';
import 'package:notsmith/core/database/database_helper.dart';

@module
abstract class DatabaseModule {
  @singleton
  DatabaseHelper get databaseHelper => DatabaseHelper.instance;
}
