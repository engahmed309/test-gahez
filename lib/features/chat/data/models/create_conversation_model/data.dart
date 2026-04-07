class Data {
  String? conversationId;
  String? providerId;
  String? userId;
  String? providerName;
  String? providerAvatar;

  Data({
    this.conversationId,
    this.providerId,
    this.userId,
    this.providerName,
    this.providerAvatar,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    conversationId: json['conversationId'] as String?,
    providerId: json['providerId'] as String?,
    userId: json['userId'] as String?,
    providerName: json['providerName'] as String?,
    providerAvatar: json['providerAvatar'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'conversationId': conversationId,
    'providerId': providerId,
    'userId': userId,
    'providerName': providerName,
    'providerAvatar': providerAvatar,
  };
}
