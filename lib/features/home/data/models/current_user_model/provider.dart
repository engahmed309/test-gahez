import 'service_category.dart';

class Provider {
  String? id;
  String? businessDescription;
  bool? isVerified;
  int? averageRating;
  int? completedTasks;
  DateTime? createdAt;
  List<ServiceCategory>? serviceCategories;

  Provider({
    this.id,
    this.businessDescription,
    this.isVerified,
    this.averageRating,
    this.completedTasks,
    this.createdAt,
    this.serviceCategories,
  });

  factory Provider.fromJson(Map<String, dynamic> json) => Provider(
    id: json['id'] as String?,
    businessDescription: json['businessDescription'] as String?,
    isVerified: json['isVerified'] as bool?,
    averageRating: json['averageRating'] as int?,
    completedTasks: json['completedTasks'] as int?,
    createdAt: json['createdAt'] == null
        ? null
        : DateTime.parse(json['createdAt'] as String),
    serviceCategories: (json['serviceCategories'] as List<dynamic>?)
        ?.map((e) => ServiceCategory.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'businessDescription': businessDescription,
    'isVerified': isVerified,
    'averageRating': averageRating,
    'completedTasks': completedTasks,
    'createdAt': createdAt?.toIso8601String(),
    'serviceCategories': serviceCategories?.map((e) => e.toJson()).toList(),
  };
}
