// lib/features/providers/data/models/get_all_providers_model/service_category.dart
class ServiceCategory {
  final String? id;
  final String? name;
  final String? iconUrl;
  final String? description;

  ServiceCategory({this.id, this.name, this.iconUrl, this.description});

  factory ServiceCategory.fromJson(Map<String, dynamic> json) {
    return ServiceCategory(
      id: json['id'] as String?,
      name: json['name'] as String?,
      iconUrl: json['iconUrl'] as String?,
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'iconUrl': iconUrl,
    'description': description,
  };

  ServiceCategory copyWith({
    String? id,
    String? name,
    String? iconUrl,
    String? description,
  }) {
    return ServiceCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      iconUrl: iconUrl ?? this.iconUrl,
      description: description ?? this.description,
    );
  }
}
