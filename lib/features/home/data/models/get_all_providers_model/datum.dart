import 'service_category.dart';
import 'user_profile_dto.dart';

class ProviderData {
  String? id;
  String? businessDescription;
  String? businessAddress;
  String? yearsOfExperience;
  List<dynamic>? businessNames;
  bool? isVerified;
  int? averageRating;
  int? completedTasks;
  DateTime? createdAt;
  List<ServiceCategory>? serviceCategories;
  UserProfileDto? userProfileDto;
  List<dynamic>? availability;

  ProviderData({
    this.id,
    this.businessDescription,
    this.yearsOfExperience,
    this.businessNames,
    this.isVerified,
    this.averageRating,
    this.completedTasks,
    this.createdAt,
    this.serviceCategories,
    this.userProfileDto,
    this.availability,
    this.businessAddress,
  });

  factory ProviderData.fromJson(Map<String, dynamic> json) => ProviderData(
    id: json['id'] as String?,
    businessDescription: json['businessDescription'] as String?,
    yearsOfExperience: json['yearsOfExperience'] as String?,
    businessNames: json['businessNames'] as List<dynamic>?,
    isVerified: json['isVerified'] as bool?,
    averageRating: json['averageRating'] as int?,
    completedTasks: json['completedTasks'] as int?,
    createdAt: json['createdAt'] == null
        ? null
        : DateTime.parse(json['createdAt'] as String),
    serviceCategories: (json['serviceCategories'] as List<dynamic>?)
        ?.map((e) => ServiceCategory.fromJson(e as Map<String, dynamic>))
        .toList(),
    userProfileDto: json['userProfileDto'] == null
        ? null
        : UserProfileDto.fromJson(
            json['userProfileDto'] as Map<String, dynamic>,
          ),
    availability: json['availability'] as List<dynamic>?,
    businessAddress: json['businessAddress'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'businessDescription': businessDescription,
    'yearsOfExperience': yearsOfExperience,
    'businessNames': businessNames,
    'isVerified': isVerified,
    'averageRating': averageRating,
    'completedTasks': completedTasks,
    'createdAt': createdAt?.toIso8601String(),
    'serviceCategories': serviceCategories?.map((e) => e.toJson()).toList(),
    'userProfileDto': userProfileDto?.toJson(),
    'availability': availability,
    'businessAddress': businessAddress,
  };
}
