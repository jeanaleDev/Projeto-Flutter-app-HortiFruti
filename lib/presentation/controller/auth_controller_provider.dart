// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_app_hortifruit/presentation/controller/user_provider.dart';

enum AuthStatus { initial, loading, authenticated, error }

class AuthState {
  final AuthStatus status;
  final String? errorMessage;
  AuthState({required this.status, this.errorMessage});
  factory AuthState.initial() => AuthState(status: AuthStatus.initial);
}

class AuthController extends StateNotifier<AuthState> {
  final Ref ref;

  AuthController(this.ref) : super(AuthState.initial());
  Future<bool> login(String email, String passWord) async {
    state = AuthState(status: AuthStatus.loading);
    await Future.delayed(Duration(seconds: 1));
    if (email == "jean@jean.com" && passWord == "123456") {
      ref.read(userProvider.notifier).login();
      state = AuthState(status: AuthStatus.authenticated);
      return true;
    } else {
      state = AuthState(
        status: AuthStatus.error,
        errorMessage: "E-mail ou senha inválidos",
      );
      return false;
    }
  }

  void logout() {
    ref.read(userProvider.notifier).logout();
    state = AuthState.initial();
  }
}

final authcontrollerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) => AuthController(ref),
);
