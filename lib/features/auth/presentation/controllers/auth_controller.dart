import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:template/features/auth/domain/entities/user_entity.dart';
import 'package:template/features/auth/presentation/providers/auth_providers.dart';

abstract class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  final UserEntity user;
  const AuthAuthenticated(this.user);
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    // Automatically trigger local session check
    Future.microtask(() => checkSession());
    return const AuthInitial();
  }

  /// Verifies if there is an active user session cached locally.
  Future<void> checkSession() async {
    state = const AuthLoading();
    final repository = ref.read(authRepositoryProvider);
    final result = await repository.getCurrentUser();
    
    result.when(
      success: (user) {
        if (user != null) {
          state = AuthAuthenticated(user);
        } else {
          state = const AuthUnauthenticated();
        }
      },
      failure: (failure) {
        state = AuthError(failure.message);
      },
    );
  }

  /// Performs secure API login.
  Future<void> login(String email, String password) async {
    state = const AuthLoading();
    final loginUseCase = ref.read(loginUseCaseProvider);
    final result = await loginUseCase(email: email, password: password);
    
    result.when(
      success: (user) {
        state = AuthAuthenticated(user);
      },
      failure: (failure) {
        state = AuthError(failure.message);
      },
    );
  }

  /// Terminates user session.
  Future<void> logout() async {
    state = const AuthLoading();
    final logoutUseCase = ref.read(logoutUseCaseProvider);
    final result = await logoutUseCase();
    
    result.when(
      success: (_) {
        state = const AuthUnauthenticated();
      },
      failure: (failure) {
        state = AuthError(failure.message);
      },
    );
  }

  /// Sets mock authentication state (for OTP or alternative flows).
  void mockLogin({required String email, required String name}) {
    final user = UserEntity(
      uid: 'mock_otp_100',
      email: email,
      displayName: name,
      role: 'admin',
      token: 'mock_otp_jwt_token',
    );
    state = AuthAuthenticated(user);
  }
}
