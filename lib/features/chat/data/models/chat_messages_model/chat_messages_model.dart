import 'data.dart';

class ChatMessagesModel {
  int? statusCode;
  dynamic meta;
  bool? succeeded;
  String? message;
  dynamic errors;
  Data? data;

  ChatMessagesModel({
    this.statusCode,
    this.meta,
    this.succeeded,
    this.message,
    this.errors,
    this.data,
  });

  factory ChatMessagesModel.fromJson(Map<String, dynamic> json) {
    return ChatMessagesModel(
      statusCode: json['statusCode'] as int?,
      meta: json['meta'] as dynamic,
      succeeded: json['succeeded'] as bool?,
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    'statusCode': statusCode,
    'meta': meta,
    'succeeded': succeeded,
    'message': message,
    'errors': errors,
    'data': data?.toJson(),
  };
}
