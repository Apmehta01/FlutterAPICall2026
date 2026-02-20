import 'package:demoapicall/core/constants/Constants.dart';
import 'package:demoapicall/core/networks/LoginState.dart';
import 'package:demoapicall/data/model/login_request_model.dart';
import 'package:demoapicall/data/source/remote/LoginApiService.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class LoginViewModel extends StateNotifier<LoginState> {
  final LoginApiService apiService;

  LoginViewModel(this.apiService) : super(const LoginState());

  Future<void> login({
    required String username,
    required String password,
  }) async {
    final user = username.trim();
    final pass = password.trim();

    if (user.isEmpty || pass.isEmpty) {
      state = state.copyWith(
        error: 'Username and password are required',
        clearToken: true,
      );
      return;
    }

    if (user != Constants.demoUsername || pass != Constants.demoPassword) {
      state = state.copyWith(
        error:
            'Invalid credentials. Use username "${Constants.demoUsername}" and password "${Constants.demoPassword}".',
        clearToken: true,
      );
      return;
    }

    try {
      state = state.copyWith(isLoading: true, error: null, clearToken: true);
      final response = await apiService.login(
        LoginRequestModel(username: user, password: pass),
      );
      state = state.copyWith(
        isLoading: false,
        token: response.accessToken,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Login failed. Please try again.',
        clearToken: true,
      );
    }
  }
}
