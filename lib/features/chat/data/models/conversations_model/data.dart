import 'conversation.dart';

class Data {
  List<Conversation>? conversations;
  int? totalCount;
  bool? hasMore;

  Data({this.conversations, this.totalCount, this.hasMore});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    conversations: (json['conversations'] as List<dynamic>?)
        ?.map((e) => Conversation.fromJson(e as Map<String, dynamic>))
        .toList(),
    totalCount: json['totalCount'] as int?,
    hasMore: json['hasMore'] as bool?,
  );

  Map<String, dynamic> toJson() => {
    'conversations': conversations?.map((e) => e.toJson()).toList(),
    'totalCount': totalCount,
    'hasMore': hasMore,
  };
}
