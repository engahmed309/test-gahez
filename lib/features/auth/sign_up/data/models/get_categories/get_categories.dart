import 'datum.dart';

class GetCategoriesModel {
  int? statusCode;
  dynamic meta;
  bool? succeeded;
  String? message;
  dynamic errors;
  List<Category>? data;

  GetCategoriesModel({
    this.statusCode,
    this.meta,
    this.succeeded,
    this.message,
    this.errors,
    this.data,
  });

  factory GetCategoriesModel.fromJson(Map<String, dynamic> json) =>
      GetCategoriesModel(
        statusCode: json['statusCode'] as int?,
        meta: json['meta'] as dynamic,
        succeeded: json['succeeded'] as bool?,
        message: json['message'] as String?,
        errors: json['errors'] as dynamic,
        data: (json['data'] as List<dynamic>?)
            ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'statusCode': statusCode,
    'meta': meta,
    'succeeded': succeeded,
    'message': message,
    'errors': errors,
    'data': data?.map((e) => e.toJson()).toList(),
  };
}
