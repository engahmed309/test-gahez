class ServiceCategory {
  String? id;
  String? name;
  String? iconUrl;
  String? description;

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
}
