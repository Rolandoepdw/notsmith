import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notsmith/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:notsmith/features/auth/data/services/auth_service.dart';
import 'package:notsmith/features/auth/domain/entities/user.dart';

class MockAuthService extends Mock implements AuthService {}
class UserFake extends Fake implements User {}

void main() {
  group('AuthCubit', () {
    late AuthCubit cubit;

    setUpAll(() {
      registerFallbackValue(UserFake());
    });

    setUp(() {
      cubit = AuthCubit(authService: AuthService.instance);
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state is unauthenticated', () {
      expect(cubit.state.whenOrNull(unauthenticated: () => true), true);
    });

    // Note: Full signInWithGoogle and checkAuthStatus tests would require
    // mocking GoogleSignIn which is complex. These are integration test candidates.
  });
}
