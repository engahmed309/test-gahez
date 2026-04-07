import 'provider.dart';

class Data {
  String? id;
  String? email;
  String? fullName;
  String? phoneNumber;
  List<dynamic>? roles;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? avatarUrl;
  bool? isActive;
  bool? isOver18Confirmed;
  String? nationalId;
  String? dateOfBirth;
  String? address;
  double? latitude;
  double? longitude;
  String? idImageFront;
  String? idImageBack;
  int? unreadNotificationsCount;
  int? unreadMessagesCount;
  Provider? provider;

  Data({
    this.id,
    this.email,
    this.fullName,
    this.phoneNumber,
    this.roles,
    this.createdAt,
    this.updatedAt,
    this.avatarUrl,
    this.isActive,
    this.isOver18Confirmed,
    this.nationalId,
    this.dateOfBirth,
    this.address,
    this.latitude,
    this.longitude,
    this.idImageFront,
    this.idImageBack,
    this.unreadNotificationsCount,
    this.unreadMessagesCount,
    this.provider,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json['id'] as String?,
    email: json['email'] as String?,
    fullName: json['fullName'] as String?,
    phoneNumber: json['phoneNumber'] as String?,
    roles: json['roles'] as List<dynamic>?,
    createdAt: json['createdAt'] == null
        ? null
        : DateTime.parse(json['createdAt'] as String),
    updatedAt: json['updatedAt'] == null
        ? null
        : DateTime.parse(json['updatedAt'] as String),
    avatarUrl: json['avatarUrl'] as String?,
    isActive: json['isActive'] as bool?,
    isOver18Confirmed: json['isOver18Confirmed'] as bool?,
    nationalId: json['nationalId'] as String?,
    dateOfBirth: json['dateOfBirth'] as String?,
    address: json['address'] as String?,
    latitude: (json['latitude'] as num?)?.toDouble(),
    longitude: (json['longitude'] as num?)?.toDouble(),
    idImageFront: json['idImageFront'] as String?,
    idImageBack: json['idImageBack'] as String?,
    unreadNotificationsCount: json['unreadNotificationsCount'] as int?,
    unreadMessagesCount: json['unreadMessagesCount'] as int?,
    provider: json['provider'] == null
        ? null
        : Provider.fromJson(json['provider'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'fullName': fullName,
    'phoneNumber': phoneNumber,
    'roles': roles,
    'createdAt': createdAt?.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
    'avatarUrl': avatarUrl,
    'isActive': isActive,
    'isOver18Confirmed': isOver18Confirmed,
    'nationalId': nationalId,
    'dateOfBirth': dateOfBirth,
    'address': address,
    'latitude': latitude,
    'longitude': longitude,
    'idImageFront': idImageFront,
    'idImageBack': idImageBack,
    'unreadNotificationsCount': unreadNotificationsCount,
    'unreadMessagesCount': unreadMessagesCount,
    'provider': provider?.toJson(),
  };
}
