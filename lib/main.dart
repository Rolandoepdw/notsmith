import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite/sqflite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:notsmith/core/di/injection.dart';
import 'package:notsmith/core/providers/app_providers.dart';
import 'package:notsmith/core/router/app_router.dart';
import 'package:notsmith/core/theme/app_theme.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart';

/// Stores the path of a .nsmith file passed via command line arguments.
/// Used by the router to auto-import on startup.
String? initialNsmithFile;

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize sqflite_ffi for desktop platforms (Windows, macOS, Linux)
  if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  // Check for .nsmith file in command line arguments
  for (final arg in args) {
    if (arg.toLowerCase().endsWith('.nsmith') && File(arg).existsSync()) {
      initialNsmithFile = arg;
      break;
    }
  }

  await configureDependencies();

  // Configure AI service with saved API key
  final prefs = await SharedPreferences.getInstance();
  final aiApiKey = prefs.getString('ai_api_key');
  if (aiApiKey != null && aiApiKey.isNotEmpty) {
    AiService.instance.configure(apiKey: aiApiKey);
  }

  runApp(const NotsmithApp());
}

class NotsmithApp extends StatelessWidget {
  const NotsmithApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppProviders(
      child: MaterialApp.router(
        title: 'Notsmith',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        routerConfig: AppRouter.router,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          FlutterQuillLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('es'),
        ],
      ),
    );
  }
}
