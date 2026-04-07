import 'data.dart';
import 'meta.dart';

class GetAllProvidersModel {
  int? statusCode;
  Meta? meta;
  bool? succeeded;
  String? message;
  dynamic errors;
  Data? data;

  GetAllProvidersModel({
    this.statusCode,
    this.meta,
    this.succeeded,
    this.message,
    this.errors,
    this.data,
  });

  factory GetAllProvidersModel.fromJson(Map<String, dynamic> json) {
    return GetAllProvidersModel(
      statusCode: json['statusCode'] as int?,
      meta: json['meta'] == null
          ? null
          : Meta.fromJson(json['meta'] as Map<String, dynamic>),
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
    'meta': meta?.toJson(),
    'succeeded': succeeded,
    'message': message,
    'errors': errors,
    'data': data?.toJson(),
  };
}
