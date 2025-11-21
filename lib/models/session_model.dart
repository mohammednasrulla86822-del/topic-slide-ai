class SessionModel {
  final String accessToken;
  final int expiresIn;
  final String? refreshToken;
  final String? tokenType;
  final String? userId;
  final String? email;

  SessionModel({
    required this.accessToken,
    required this.expiresIn,
    this.refreshToken,
    this.tokenType,
    this.userId,
    this.email,
  });

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    final user = json['user'] ?? json['currentSession']?['user'];
    return SessionModel(
      accessToken: json['access_token'] ??
          json['currentSession']?['access_token'] ?? '',
      expiresIn: json['expires_in'] ?? json['currentSession']?['expires_in'] ??
          0,
      refreshToken: json['refresh_token'] ??
          json['currentSession']?['refresh_token'],
      tokenType: json['token_type'] ?? json['currentSession']?['token_type'],
      userId: user != null ? user['id'] : null,
      email: user != null ? user['email'] : null,
    );
  }

  Map<String, dynamic> toJson() =>
      {
        'access_token': accessToken,
        'expires_in': expiresIn,
        'refresh_token': refreshToken,
        'token_type': tokenType,
        'user_id': userId,
        'email': email,
      };
}
