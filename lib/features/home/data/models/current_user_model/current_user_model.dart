import 'dart:convert';

import '../../../domain/entity/current_user_entity.dart';

class CurrentUserModel extends CurrentUserEntity {
  CurrentUserModel({
    super.statusCode,
    super.metaJson,
    super.succeeded,
    super.message,
    super.errorsJson,
    super.id,
    super.email,
    super.fullName,
    super.phoneNumber,
    super.roles,
    super.createdAt,
    super.updatedAt,
    super.avatarUrl,
    super.isActive,
    super.isOver18Confirmed,
    super.nationalId,
    super.dateOfBirth,
    super.address,
    super.latitude,
    super.longitude,
    super.idImageFront,
    super.idImageBack,
    super.unreadNotificationsCount,
    super.unreadMessagesCount,
    super.providerId,
    super.providerBusinessDescription,
    super.providerIsVerified,
    super.providerAverageRating,
    super.providerCompletedTasks,
    super.providerCreatedAt,
    super.providerServiceCategoriesJson,
  });

  factory CurrentUserModel.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] as Map<String, dynamic>?);
    final provider = (data?['provider'] as Map<String, dynamic>?);

    List<String>? roles;
    final rolesRaw = data?['roles'];
    if (rolesRaw is List) {
      roles = rolesRaw.map((e) => e.toString()).toList();
    }

    // serviceCategories -> JSON String
    String? serviceCatsJson;
    final sc = provider?['serviceCategories'];
    if (sc is List) {
      serviceCatsJson = jsonEncode(sc);
    }

    DateTime? parseDate(String? s) =>
        (s == null || s.isEmpty) ? null : DateTime.tryParse(s);

    return CurrentUserModel(
      statusCode: json['statusCode'] as int?,
      metaJson: json['meta'] == null ? null : jsonEncode(json['meta']),
      succeeded: json['succeeded'] as bool?,
      message: json['message'] as String?,
      errorsJson: json['errors'] == null ? null : jsonEncode(json['errors']),

      // user data
      id: data?['id'] as String?,
      email: data?['email'] as String?,
      fullName: data?['fullName'] as String?,
      phoneNumber: data?['phoneNumber'] as String?,
      roles: roles,
      createdAt: parseDate(data?['createdAt'] as String?),
      updatedAt: parseDate(data?['updatedAt'] as String?),
      avatarUrl: data?['avatarUrl'] as String?,
      isActive: data?['isActive'] as bool?,
      isOver18Confirmed: data?['isOver18Confirmed'] as bool?,
      nationalId: data?['nationalId'] as String?,
      dateOfBirth: parseDate(data?['dateOfBirth'] as String?),
      address: data?['address'] as String?,
      latitude: (data?['latitude'] as num?)?.toDouble(),
      longitude: (data?['longitude'] as num?)?.toDouble(),
      idImageFront: data?['idImageFront'] as String?,
      idImageBack: data?['idImageBack'] as String?,
      unreadNotificationsCount: (data?['unreadNotificationsCount'] as num?)
          ?.toInt(),
      unreadMessagesCount: (data?['unreadMessagesCount'] as num?)?.toInt(),

      // provider
      providerId: provider?['id'] as String?,
      providerBusinessDescription: provider?['businessDescription'] as String?,
      providerIsVerified: provider?['isVerified'] as bool?,
      providerAverageRating: (provider?['averageRating'] as num?)?.toDouble(),
      providerCompletedTasks: (provider?['completedTasks'] as num?)?.toInt(),
      providerCreatedAt: parseDate(provider?['createdAt'] as String?),
      providerServiceCategoriesJson: serviceCatsJson,
    );
  }
}
