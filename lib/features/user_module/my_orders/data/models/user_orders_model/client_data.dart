class ClientData {
  String? id;
  String? fullName;
  String? avatarUrl;
  String? email;
  String? phoneNumber;
  double? longitude;
  double? latitude;
  String? address;

  ClientData({
    this.id,
    this.fullName,
    this.avatarUrl,
    this.email,
    this.phoneNumber,
    this.longitude,
    this.latitude,
    this.address,
  });

  factory ClientData.fromJson(Map<String, dynamic> json) => ClientData(
    id: json['id'] as String?,
    fullName: json['fullName'] as String?,
    avatarUrl: json['avatarUrl'] as String?,
    email: json['email'] as String?,
    phoneNumber: json['phoneNumber'] as String?,
    longitude: (json['longitude'] as num?)?.toDouble(),
    latitude: (json['latitude'] as num?)?.toDouble(),
    address: json['address'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullName': fullName,
    'avatarUrl': avatarUrl,
    'email': email,
    'phoneNumber': phoneNumber,
    'longitude': longitude,
    'latitude': latitude,
    'address': address,
  };
}
