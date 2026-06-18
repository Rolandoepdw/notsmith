import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/auth/data/services/auth_service.dart';
import 'package:notsmith/features/auth/domain/entities/user.dart';

part 'auth_cubit.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState.unauthenticated() = _Unauthenticated;
  const factory AuthState.loading() = _AuthLoading;
  const factory AuthState.authenticated(User user) = _Authenticated;
  const factory AuthState.error(String message) = _AuthError;
}

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService;

  AuthCubit({required AuthService authService})
      : _authService = authService,
        super(const AuthState.unauthenticated());

  Future<void> signInWithGoogle() async {
    emit(const AuthState.loading());
    try {
      final user = await _authService.signIn();
      if (user != null) {
        emit(AuthState.authenticated(user));
      } else {
        emit(const AuthState.unauthenticated());
      }
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[AuthCubit] signInWithGoogle error: $e\n$stackTrace');
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    emit(const AuthState.unauthenticated());
  }

  Future<void> checkAuthStatus() async {
    final user = await _authService.checkSignIn();
    if (user != null) {
      emit(AuthState.authenticated(user));
    }
  }
}
