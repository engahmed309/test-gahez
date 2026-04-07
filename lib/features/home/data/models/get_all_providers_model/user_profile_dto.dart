class UserProfileDto {
  String? fullName;
  String? avatarUrl;
  String? email;
  String? phoneNumber;
  double? lat;
  double? lng;
  UserProfileDto({
    this.fullName,
    this.avatarUrl,
    this.email,
    this.phoneNumber,
    this.lat,
    this.lng,
  });

  factory UserProfileDto.fromJson(Map<String, dynamic> json) {
    return UserProfileDto(
      fullName: json['fullName'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      lat: json['latitude'] as double?,
      lng: json['longitude'] as double?,
    );
  }

  Map<String, dynamic> toJson() => {
    'fullName': fullName,
    'avatarUrl': avatarUrl,
    'email': email,
    'phoneNumber': phoneNumber,
    'latitude': lat,
    'longitude': lng,
  };
}
