import 'other_user.dart';

class Conversation {
  String? id;
  OtherUser? otherUser;
  dynamic lastMessage;
  int? unreadCount;
  DateTime? lastMessageAt;
  dynamic bookingId;

  Conversation({
    this.id,
    this.otherUser,
    this.lastMessage,
    this.unreadCount,
    this.lastMessageAt,
    this.bookingId,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) => Conversation(
    id: json['id'] as String?,
    otherUser: json['otherUser'] == null
        ? null
        : OtherUser.fromJson(json['otherUser'] as Map<String, dynamic>),
    lastMessage: json['lastMessage'] as dynamic,
    unreadCount: json['unreadCount'] as int?,
    lastMessageAt: json['lastMessageAt'] == null
        ? null
        : DateTime.parse(json['lastMessageAt'] as String),
    bookingId: json['bookingId'] as dynamic,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'otherUser': otherUser?.toJson(),
    'lastMessage': lastMessage,
    'unreadCount': unreadCount,
    'lastMessageAt': lastMessageAt?.toIso8601String(),
    'bookingId': bookingId,
  };
}
