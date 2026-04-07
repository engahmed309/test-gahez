class RefreshToken {
  String? tokenString;
  DateTime? expireAt;

  RefreshToken({this.tokenString, this.expireAt});

  factory RefreshToken.fromJson(Map<String, dynamic> json) => RefreshToken(
    tokenString: json['tokenString'] as String?,
    expireAt: json['expireAt'] == null
        ? null
        : DateTime.parse(json['expireAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'tokenString': tokenString,
    'expireAt': expireAt?.toIso8601String(),
  };
}
