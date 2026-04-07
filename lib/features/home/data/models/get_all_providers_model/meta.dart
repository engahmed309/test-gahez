class Meta {
  String? name;
  String? value;
  bool? resourceNotFound;
  String? searchedLocation;

  Meta({this.name, this.value, this.resourceNotFound, this.searchedLocation});

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    name: json['name'] as String?,
    value: json['value'] as String?,
    resourceNotFound: json['resourceNotFound'] as bool?,
    searchedLocation: json['searchedLocation'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'value': value,
    'resourceNotFound': resourceNotFound,
    'searchedLocation': searchedLocation,
  };
}
