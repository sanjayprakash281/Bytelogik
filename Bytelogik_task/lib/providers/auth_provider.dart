import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

class AuthState {
  final bool isAuthenticated;
  final String? email;
  final String? error;

  AuthState({this.isAuthenticated = false, this.email, this.error});
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _authService;

  AuthNotifier(this._authService) : super(AuthState());

  Future<void> login(String email, String password) async {
    try {
      final result = await _authService.login(email, password);
      if (result['success']) {
        state = AuthState(isAuthenticated: true, email: email);
      } else {
        state = AuthState(error: result['message']);
      }
    } catch (e) {
      state = AuthState(error: e.toString());
    }
  }

  Future<void> signup(String email, String password) async {
    try {
      final result = await _authService.signup(email, password);
      if (result['success']) {
        state = AuthState(isAuthenticated: true, email: email);
      } else {
        state = AuthState(error: result['message']);
      }
    } catch (e) {
      state = AuthState(error: e.toString());
    }
  }

  void logout() {
    state = AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(AuthService());
});