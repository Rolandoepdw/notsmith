import 'package:google_sign_in/google_sign_in.dart';
import 'package:notsmith/features/auth/domain/entities/user.dart';

class AuthService {
  static final AuthService instance = AuthService._();
  AuthService._();

  User? _currentUser;

  User? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;

  /// Check if user is already signed in (lightweight check)
  Future<User?> checkSignIn() async {
    try {
      final account = await GoogleSignIn.instance.attemptLightweightAuthentication();
      if (account != null) {
        _currentUser = _mapAccount(account);
        return _currentUser;
      }
      return null;
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[AuthService] signOut error: $e\n$stackTrace');
      _currentUser = null;
      return null;
    }
  }

  /// Sign in with Google (shows consent screen)
  Future<User?> signIn() async {
    try {
      final account = await GoogleSignIn.instance.authenticate();
      _currentUser = _mapAccount(account);
      return _currentUser;
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[AuthService] signIn error: $e\n$stackTrace');
      throw Exception('Google Sign-In failed: $e');
    }
  }

  /// Sign out
  Future<void> signOut() async {
    await GoogleSignIn.instance.disconnect();
    _currentUser = null;
  }

  User _mapAccount(GoogleSignInAccount account) {
    return User(
      id: account.id,
      email: account.email,
      displayName: account.displayName,
      photoUrl: account.photoUrl,
      createdAt: DateTime.now(),
      lastLoginAt: DateTime.now(),
    );
  }
}
