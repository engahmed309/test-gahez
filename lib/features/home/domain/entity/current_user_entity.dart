import 'dart:convert';

import 'package:hive/hive.dart';

part 'current_user_entity.g.dart';

@HiveType(typeId: 30) // اختَر رقم ثابت وجديد لو كنت مسجّل قبل كده
class CurrentUserEntity extends HiveObject {
  // --- Response envelope ---
  @HiveField(0)
  int? statusCode;
  @HiveField(1)
  String? metaJson; // نخزن meta كـ JSON لو رجع object
  @HiveField(2)
  bool? succeeded;
  @HiveField(3)
  String? message;
  @HiveField(4)
  String? errorsJson; // نخزن errors كـ JSON لو رجع object

  // --- User data ---
  @HiveField(5)
  String? id;
  @HiveField(6)
  String? email;
  @HiveField(7)
  String? fullName;
  @HiveField(8)
  String? phoneNumber;
  @HiveField(9)
  List<String>? roles;
  @HiveField(10)
  DateTime? createdAt;
  @HiveField(11)
  DateTime? updatedAt;
  @HiveField(12)
  String? avatarUrl;
  @HiveField(13)
  bool? isActive;
  @HiveField(14)
  bool? isOver18Confirmed;
  @HiveField(15)
  String? nationalId;
  @HiveField(16)
  DateTime? dateOfBirth;
  @HiveField(17)
  String? address;
  @HiveField(18)
  double? latitude;
  @HiveField(19)
  double? longitude;
  @HiveField(20)
  String? idImageFront;
  @HiveField(21)
  String? idImageBack;
  @HiveField(22)
  int? unreadNotificationsCount;
  @HiveField(23)
  int? unreadMessagesCount;

  // --- Provider (flattened) ---
  @HiveField(24)
  String? providerId;
  @HiveField(25)
  String? providerBusinessDescription;
  @HiveField(26)
  bool? providerIsVerified;
  @HiveField(27)
  double? providerAverageRating;
  @HiveField(28)
  int? providerCompletedTasks;
  @HiveField(29)
  DateTime? providerCreatedAt;

  /// نخزن serviceCategories كلها كسلسلة JSON (List<Map>)
  @HiveField(30)
  String? providerServiceCategoriesJson;

  CurrentUserEntity({
    this.statusCode,
    this.metaJson,
    this.succeeded,
    this.message,
    this.errorsJson,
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
    this.providerId,
    this.providerBusinessDescription,
    this.providerIsVerified,
    this.providerAverageRating,
    this.providerCompletedTasks,
    this.providerCreatedAt,
    this.providerServiceCategoriesJson,
  });

  /// هيلبر لفك الكاتيجوريز لما تحتاجها
  List<Map<String, dynamic>> get providerServiceCategories {
    final raw = providerServiceCategoriesJson;
    if (raw == null || raw.isEmpty) return const [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>();
  }
}
