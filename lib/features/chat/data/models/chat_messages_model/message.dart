class Message {
  String? id;
  String? conversationId;
  String? senderId;
  String? content;
  dynamic attachmentUrl;
  bool? isRead;
  DateTime? createdAt;
  String? senderName;
  String? senderAvatar;

  Message({
    this.id,
    this.conversationId,
    this.senderId,
    this.content,
    this.attachmentUrl,
    this.isRead,
    this.createdAt,
    this.senderName,
    this.senderAvatar,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    id: json['id'] as String?,
    conversationId: json['conversationId'] as String?,
    senderId: json['senderId'] as String?,
    content: json['content'] as String?,
    attachmentUrl: json['attachmentUrl'] as dynamic,
    isRead: json['isRead'] as bool?,
    createdAt: json['createdAt'] == null
        ? null
        : DateTime.parse(json['createdAt'] as String),
    senderName: json['senderName'] as String?,
    senderAvatar: json['senderAvatar'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'conversationId': conversationId,
    'senderId': senderId,
    'content': content,
    'attachmentUrl': attachmentUrl,
    'isRead': isRead,
    'createdAt': createdAt?.toIso8601String(),
    'senderName': senderName,
    'senderAvatar': senderAvatar,
  };
}
