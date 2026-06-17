import 'package:injectable/injectable.dart';
import 'package:notsmith/features/auth/data/services/auth_service.dart';
import 'package:notsmith/features/auth/presentation/cubit/auth_cubit.dart';

@module
abstract class AuthModule {
  @singleton
  AuthService get authService => AuthService.instance;

  @injectable
  AuthCubit authCubit(AuthService authService) => AuthCubit(authService: authService);
}
