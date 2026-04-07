import 'client_data.dart';

class UserOrdersDatum {
  String? id;
  String? title;
  String? description;
  List<dynamic>? images;
  int? price;
  String? categoryId;
  String? userId;
  String? providerId;
  bool? isFeatured;
  bool? isFavorite;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  String? scheduledDate;
  int? status;
  dynamic completedAt;
  dynamic acceptedAt;
  dynamic startedAt;
  ClientData? clientData;
  dynamic providerData;

  UserOrdersDatum({
    this.id,
    this.title,
    this.description,
    this.images,
    this.price,
    this.categoryId,
    this.userId,
    this.providerId,
    this.isFeatured,
    this.isFavorite,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.scheduledDate,
    this.status,
    this.completedAt,
    this.acceptedAt,
    this.startedAt,
    this.clientData,
    this.providerData,
  });

  factory UserOrdersDatum.fromJson(Map<String, dynamic> json) =>
      UserOrdersDatum(
        id: json['id'] as String?,
        title: json['title'] as String?,
        description: json['description'] as String?,
        images: json['images'] as List<dynamic>?,
        price: json['price'] as int?,
        categoryId: json['categoryId'] as String?,
        userId: json['userId'] as String?,
        providerId: json['providerId'] as String?,
        isFeatured: json['isFeatured'] as bool?,
        isFavorite: json['isFavorite'] as bool?,
        isActive: json['isActive'] as bool?,
        createdAt: json['createdAt'] as String?,
        updatedAt: json['updatedAt'] as String?,
        scheduledDate: json['scheduledDate'] as String?,
        status: json['status'] as int?,
        completedAt: json['completedAt'] as dynamic,
        acceptedAt: json['acceptedAt'] as dynamic,
        startedAt: json['startedAt'] as dynamic,
        clientData: json['clientData'] == null
            ? null
            : ClientData.fromJson(json['clientData'] as Map<String, dynamic>),
        providerData: json['providerData'] as dynamic,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'images': images,
    'price': price,
    'categoryId': categoryId,
    'userId': userId,
    'providerId': providerId,
    'isFeatured': isFeatured,
    'isFavorite': isFavorite,
    'isActive': isActive,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    'scheduledDate': scheduledDate,
    'status': status,
    'completedAt': completedAt,
    'acceptedAt': acceptedAt,
    'startedAt': startedAt,
    'clientData': clientData?.toJson(),
    'providerData': providerData,
  };
}
