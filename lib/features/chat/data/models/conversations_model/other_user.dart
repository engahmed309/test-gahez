class OtherUser {
  String? id;
  dynamic firstName;
  dynamic lastName;
  String? fullName;
  String? avatarUrl;

  OtherUser({
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.avatarUrl,
  });

  factory OtherUser.fromJson(Map<String, dynamic> json) => OtherUser(
    id: json['id'] as String?,
    firstName: json['firstName'] as dynamic,
    lastName: json['lastName'] as dynamic,
    fullName: json['fullName'] as String?,
    avatarUrl: json['avatarUrl'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'firstName': firstName,
    'lastName': lastName,
    'fullName': fullName,
    'avatarUrl': avatarUrl,
  };
}
