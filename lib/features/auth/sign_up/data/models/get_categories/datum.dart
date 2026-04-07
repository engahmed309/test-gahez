class Category {
  String? id;
  String? name;
  bool? isActive;
  String? description;
  String? iconUrl;
  DateTime? createdAt;

  Category({
    this.id,
    this.name,
    this.isActive,
    this.description,
    this.iconUrl,
    this.createdAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as String?,
    name: json['name'] as String?,
    isActive: json['isActive'] as bool?,
    description: json['description'] as String?,
    iconUrl: json['iconUrl'] as String?,
    createdAt: json['createdAt'] == null
        ? null
        : DateTime.parse(json['createdAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'isActive': isActive,
    'description': description,
    'iconUrl': iconUrl,
    'createdAt': createdAt?.toIso8601String(),
  };
}
