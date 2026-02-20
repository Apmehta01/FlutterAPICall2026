class LoginResponseModel {
  final int id;
  final String username;
  final String accessToken;
  final String refreshToken;

  const LoginResponseModel({
    required this.id,
    required this.username,
    required this.accessToken,
    required this.refreshToken,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      id: json['id'] as int? ?? 0,
      username: json['username'] as String? ?? '',
      accessToken: json['accessToken'] as String? ?? '',
      refreshToken: json['refreshToken'] as String? ?? '',
    );
  }
}
