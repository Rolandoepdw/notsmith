import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'injection.config.dart';

final getIt = GetIt.instance;

/// Configura todas las dependencias de la app.
/// Llamar antes de runApp().
@InjectableInit()
Future<void> configureDependencies() async => getIt.init();
