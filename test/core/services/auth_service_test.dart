import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mocktail/mocktail.dart';
import 'package:your_job/core/services/auth_service.dart';

class MockFirebaseAuth extends Mock implements FirebaseAuth {}
class MockUser extends Mock implements User {}
class MockUserCredential extends Mock implements UserCredential {}
class MockGoogleSignIn extends Mock implements GoogleSignIn {}
class MockGoogleSignInAccount extends Mock implements GoogleSignInAccount {}
class MockGoogleSignInAuthentication extends Mock implements GoogleSignInAuthentication {}

void main() {
  late MockFirebaseAuth mockAuth;
  late MockGoogleSignIn mockGoogleSignIn;
  late AuthService authService;

  setUp(() {
    mockAuth = MockFirebaseAuth();
    mockGoogleSignIn = MockGoogleSignIn();
    authService = AuthService(
      auth: mockAuth,
      googleSignIn: mockGoogleSignIn,
    );
  });

  group('AuthService', () {
    test('isAuthenticated returns false when no user', () {
      when(() => mockAuth.currentUser).thenReturn(null);
      expect(authService.isAuthenticated, false);
    });

    test('isAuthenticated returns true when user exists', () {
      when(() => mockAuth.currentUser).thenReturn(MockUser());
      expect(authService.isAuthenticated, true);
    });

    test('signUpWithEmail returns AuthFailure on FirebaseAuthException', () async {
      when(
        () => mockAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(FirebaseAuthException(code: 'email-already-in-use'));

      final result = await authService.signUpWithEmail(
        email: 'test@test.com',
        password: 'password123',
        displayName: 'Test',
      );

      expect(result, isA<AuthFailure>());
      expect((result as AuthFailure).message, contains('existe déjà'));
    });

    test('signInWithEmail returns AuthFailure on wrong password', () async {
      when(
        () => mockAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(FirebaseAuthException(code: 'wrong-password'));

      final result = await authService.signInWithEmail(
        email: 'test@test.com',
        password: 'wrong',
      );

      expect(result, isA<AuthFailure>());
      expect((result as AuthFailure).message, contains('incorrect'));
    });

    test('sendPasswordResetEmail returns AuthSuccess on success', () async {
      when(
        () => mockAuth.sendPasswordResetEmail(email: any(named: 'email')),
      ).thenAnswer((_) async {});

      final result = await authService.sendPasswordResetEmail('test@test.com');

      expect(result, isA<AuthSuccess>());
    });

    test('signOut calls both google sign out and firebase sign out', () async {
      when(() => mockGoogleSignIn.signOut()).thenAnswer((_) async {});
      when(() => mockAuth.signOut()).thenAnswer((_) async {});

      await authService.signOut();

      verify(() => mockGoogleSignIn.signOut()).called(1);
      verify(() => mockAuth.signOut()).called(1);
    });
  });
}