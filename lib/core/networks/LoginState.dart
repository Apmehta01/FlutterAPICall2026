class LoginState {
  final bool isLoading;
  final String? token;
  final String? error;

  const LoginState({this.isLoading = false, this.token, this.error});

  bool get isSuccess => token != null && token!.isNotEmpty;

  LoginState copyWith({
    bool? isLoading,
    String? token,
    String? error,
    bool clearToken = false,
  }) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      token: clearToken ? null : (token ?? this.token),
      error: error,
    );
  }
}
