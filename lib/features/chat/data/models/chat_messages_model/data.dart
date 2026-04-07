import 'message.dart';

class Data {
  List<Message>? messages;
  int? totalCount;
  bool? hasMore;

  Data({this.messages, this.totalCount, this.hasMore});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    messages: (json['messages'] as List<dynamic>?)
        ?.map((e) => Message.fromJson(e as Map<String, dynamic>))
        .toList(),
    totalCount: json['totalCount'] as int?,
    hasMore: json['hasMore'] as bool?,
  );

  Map<String, dynamic> toJson() => {
    'messages': messages?.map((e) => e.toJson()).toList(),
    'totalCount': totalCount,
    'hasMore': hasMore,
  };
}
