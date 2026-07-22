import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_job/core/services/auth_service.dart';
import 'package:your_job/core/services/firestore_service.dart';
import 'package:your_job/core/providers/user_session_provider.dart';

/// Auth service provider (singleton).
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

/// Firestore service provider (singleton).
final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});

/// Authentication state enum.
enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

/// Auth state with user and status.
class AuthState {
  final AuthStatus status;
  final User? user;
  final String? errorMessage;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.errorMessage,
  });

  bool get isAuthenticated => status == AuthStatus.authenticated && user != null;

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? errorMessage,
    bool clearUser = false,
    bool clearError = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: clearUser ? null : (user ?? this.user),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// Auth notifier handling all authentication operations.
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _authService;
  final FirestoreService _firestoreService;
  final Ref _ref;

  AuthNotifier(this._authService, this._firestoreService, this._ref)
      : super(const AuthState()) {
    _init();
  }

  void _init() {
    _authService.authStateChanges.listen((user) async {
      if (user != null) {
        // Load user profile from Firestore
        final profile = await _firestoreService.getUserProfile(user.uid);
        if (profile != null) {
          _ref.read(userSessionProvider.notifier).setDisplayName(profile.displayName);
          if (profile.selectedCareerId != null) {
            // Career will be loaded from the career data
          }
        }
        state = state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          clearError: true,
        );
      } else {
        state = state.copyWith(
          status: AuthStatus.unauthenticated,
          clearUser: true,
          clearError: true,
        );
      }
    });
  }

  /// Sign up with email and password.
  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) async {
    state = state.copyWith(status: AuthStatus.loading, clearError: true);

    final result = await _authService.signUpWithEmail(
      email: email,
      password: password,
      displayName: displayName,
    );

    switch (result) {
      case AuthSuccess(:final user):
        // Create initial Firestore profile
        await _firestoreService.saveUserProfile(
          UserProfile(
            uid: user!.uid,
            displayName: displayName,
            email: email,
            createdAt: DateTime.now(),
            lastActiveAt: DateTime.now(),
          ),
        );
        _ref.read(userSessionProvider.notifier).setDisplayName(displayName);
        state = state.copyWith(status: AuthStatus.authenticated, user: user);
      case AuthFailure(:final message):
        state = state.copyWith(
          status: AuthStatus.error,
          errorMessage: message,
        );
    }
  }

  /// Sign in with email and password.
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(status: AuthStatus.loading, clearError: true);

    final result = await _authService.signInWithEmail(
      email: email,
      password: password,
    );

    switch (result) {
      case AuthSuccess(:final user):
        state = state.copyWith(status: AuthStatus.authenticated, user: user);
      case AuthFailure(:final message):
        state = state.copyWith(
          status: AuthStatus.error,
          errorMessage: message,
        );
    }
  }

  /// Sign in with Google.
  Future<void> signInWithGoogle() async {
    state = state.copyWith(status: AuthStatus.loading, clearError: true);

    final result = await _authService.signInWithGoogle();

    switch (result) {
      case AuthSuccess(:final user):
        // Check if profile exists, create if not
        final existingProfile =
            await _firestoreService.getUserProfile(user!.uid);
        if (existingProfile == null) {
          await _firestoreService.saveUserProfile(
            UserProfile(
              uid: user!.uid,
              displayName: user.displayName ?? 'Utilisateur',
              email: user.email,
              photoUrl: user.photoURL,
              createdAt: DateTime.now(),
              lastActiveAt: DateTime.now(),
            ),
          );
        }
        state = state.copyWith(status: AuthStatus.authenticated, user: user);
      case AuthFailure(:final message):
        state = state.copyWith(
          status: AuthStatus.error,
          errorMessage: message,
        );
    }
  }

  /// Sign out.
  Future<void> signOut() async {
    await _authService.signOut();
    _ref.read(userSessionProvider.notifier).reset();
    state = const AuthState(status: AuthStatus.unauthenticated);
  }

  /// Send password reset email.
  Future<void> sendPasswordResetEmail(String email) async {
    state = state.copyWith(status: AuthStatus.loading, clearError: true);

    final result = await _authService.sendPasswordResetEmail(email);

    switch (result) {
      case AuthSuccess():
        state = state.copyWith(status: AuthStatus.unauthenticated);
      case AuthFailure(:final message):
        state = state.copyWith(
          status: AuthStatus.error,
          errorMessage: message,
        );
    }
  }

  /// Clear error state.
  void clearError() {
    state = state.copyWith(clearError: true);
  }
}

/// Auth provider.
final authProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authService = ref.watch(authServiceProvider);
  final firestoreService = ref.watch(firestoreServiceProvider);
  return AuthNotifier(authService, firestoreService, ref);
});