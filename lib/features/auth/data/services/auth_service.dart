import 'package:google_sign_in/google_sign_in.dart';
import 'package:notsmith/features/auth/domain/entities/user.dart';

class AuthService {
  static final AuthService instance = AuthService._();
  AuthService._();

  GoogleSignInAccount? _currentUser;

  GoogleSignInAccount? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;

  Future<User?> signIn() async {
    try {
      final account = await GoogleSignIn.instance.signIn();
      if (account == null) return null;

      _currentUser = account;

      return User(
        id: account.id,
        email: account.email,
        displayName: account.displayName,
        photoUrl: account.photoUrl,
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
      );
    } catch (e) {
      throw Exception('Google Sign-In failed: $e');
    }
  }

  Future<void> signOut() async {
    await GoogleSignIn.instance.signOut();
    _currentUser = null;
  }

  Future<User?> signInSilently() async {
    try {
      final account = await GoogleSignIn.instance.signInSilently();
      if (account == null) return null;

      _currentUser = account;

      return User(
        id: account.id,
        email: account.email,
        displayName: account.displayName,
        photoUrl: account.photoUrl,
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
      );
    } catch (e) {
      return null;
    }
  }
}
