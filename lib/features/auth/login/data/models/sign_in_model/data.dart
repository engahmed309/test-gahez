import 'refresh_token.dart';

class Data {
  String? accessToken;
  DateTime? expiresAt;
  List<dynamic>? roles;
  RefreshToken? refreshToken;

  Data({this.accessToken, this.expiresAt, this.roles, this.refreshToken});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    accessToken: json['accessToken'] as String?,
    expiresAt: json['expiresAt'] == null
        ? null
        : DateTime.parse(json['expiresAt'] as String),
    roles: json['roles'] as List<dynamic>?,
    refreshToken: json['refreshToken'] == null
        ? null
        : RefreshToken.fromJson(json['refreshToken'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'accessToken': accessToken,
    'expiresAt': expiresAt?.toIso8601String(),
    'roles': roles,
    'refreshToken': refreshToken?.toJson(),
  };
}
