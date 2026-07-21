import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Authentication result wrapper.
sealed class AuthResult {
  const AuthResult();
}

final class AuthSuccess extends AuthResult {
  final User user;
  const AuthSuccess(this.user);
}

final class AuthFailure extends AuthResult {
  final String message;
  final String? code;
  const AuthFailure(this.message, {this.code});
}

/// Firebase Authentication service abstraction.
/// All auth operations go through this service.
final class AuthService {
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  AuthService({
    FirebaseAuth? auth,
    GoogleSignIn? googleSignIn,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn();

  /// Stream of authentication state changes.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Current user if authenticated.
  User? get currentUser => _auth.currentUser;

  /// Whether the user is authenticated.
  bool get isAuthenticated => _auth.currentUser != null;

  /// Sign up with email and password.
  Future<AuthResult> signUpWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      // Update display name
      await credential.user?.updateDisplayName(displayName.trim());
      await credential.user?.reload();

      return AuthSuccess(credential.user!);
    } on FirebaseAuthException catch (e) {
      return AuthFailure(
        _mapAuthErrorMessage(e.code),
        code: e.code,
      );
    } catch (e) {
      return AuthFailure('Une erreur est survenue. Veuillez réessayer.');
    }
  }

  /// Sign in with email and password.
  Future<AuthResult> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return AuthSuccess(credential.user!);
    } on FirebaseAuthException catch (e) {
      return AuthFailure(
        _mapAuthErrorMessage(e.code),
        code: e.code,
      );
    } catch (e) {
      return AuthFailure('Une erreur est survenue. Veuillez réessayer.');
    }
  }

  /// Sign in with Google.
  Future<AuthResult> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return const AuthFailure('Connexion annulée.');
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final result = await _auth.signInWithCredential(credential);
      return AuthSuccess(result.user!);
    } on FirebaseAuthException catch (e) {
      return AuthFailure(
        _mapAuthErrorMessage(e.code),
        code: e.code,
      );
    } catch (e) {
      return AuthFailure('Une erreur est survenue. Veuillez réessayer.');
    }
  }

  /// Sign out the current user.
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  /// Send password reset email.
  Future<AuthResult> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return const AuthSuccess(null as dynamic);
    } on FirebaseAuthException catch (e) {
      return AuthFailure(
        _mapAuthErrorMessage(e.code),
        code: e.code,
      );
    } catch (e) {
      return AuthFailure('Une erreur est survenue. Veuillez réessayer.');
    }
  }

  /// Delete the current user account.
  Future<AuthResult> deleteAccount() async {
    try {
      await _auth.currentUser?.delete();
      return const AuthSuccess(null as dynamic);
    } on FirebaseAuthException catch (e) {
      return AuthFailure(
        _mapAuthErrorMessage(e.code),
        code: e.code,
      );
    } catch (e) {
      return AuthFailure('Une erreur est survenue. Veuillez réessayer.');
    }
  }

  /// Map Firebase auth error codes to user-friendly French messages.
  String _mapAuthErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'Aucun compte trouvé avec cet email.';
      case 'wrong-password':
        return 'Mot de passe incorrect.';
      case 'invalid-credential':
        return 'Email ou mot de passe incorrect.';
      case 'invalid-email':
        return 'Adresse email invalide.';
      case 'user-disabled':
        return 'Ce compte a été désactivé.';
      case 'email-already-in-use':
        return 'Un compte existe déjà avec cet email.';
      case 'weak-password':
        return 'Le mot de passe doit contenir au moins 6 caractères.';
      case 'operation-not-allowed':
        return 'Cette méthode de connexion n\'est pas activée.';
      case 'too-many-requests':
        return 'Trop de tentatives. Veuillez réessayer plus tard.';
      case 'network-request-failed':
        return 'Problème de connexion. Vérifie ta connexion internet.';
      case 'account-exists-with-different-credential':
        return 'Un compte existe déjà avec une autre méthode de connexion.';
      default:
        return 'Une erreur est survenue. Veuillez réessayer.';
    }
  }
}