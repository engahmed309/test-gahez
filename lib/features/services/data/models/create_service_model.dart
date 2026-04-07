class CreateServiceModel {
  int? statusCode;
  dynamic meta;
  bool? succeeded;
  String? message;
  dynamic errors;
  String? data;

  CreateServiceModel({
    this.statusCode,
    this.meta,
    this.succeeded,
    this.message,
    this.errors,
    this.data,
  });

  factory CreateServiceModel.fromJson(Map<String, dynamic> json) {
    return CreateServiceModel(
      statusCode: json['statusCode'] as int?,
      meta: json['meta'] as dynamic,
      succeeded: json['succeeded'] as bool?,
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
      data: json['data'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'statusCode': statusCode,
    'meta': meta,
    'succeeded': succeeded,
    'message': message,
    'errors': errors,
    'data': data,
  };
}
