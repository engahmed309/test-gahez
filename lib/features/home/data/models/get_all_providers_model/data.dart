import 'datum.dart';

class Data {
  List<ProviderData>? providerData;
  int? currentPage;
  int? totalPages;
  int? totalCount;
  dynamic meta;
  int? pageSize;
  bool? hasPreviousPage;
  bool? hasNextPage;
  List<dynamic>? messages;
  bool? succeeded;

  Data({
    this.providerData,
    this.currentPage,
    this.totalPages,
    this.totalCount,
    this.meta,
    this.pageSize,
    this.hasPreviousPage,
    this.hasNextPage,
    this.messages,
    this.succeeded,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    providerData: (json['data'] as List<dynamic>?)
        ?.map((e) => ProviderData.fromJson(e as Map<String, dynamic>))
        .toList(),
    currentPage: json['currentPage'] as int?,
    totalPages: json['totalPages'] as int?,
    totalCount: json['totalCount'] as int?,
    meta: json['meta'] as dynamic,
    pageSize: json['pageSize'] as int?,
    hasPreviousPage: json['hasPreviousPage'] as bool?,
    hasNextPage: json['hasNextPage'] as bool?,
    messages: json['messages'] as List<dynamic>?,
    succeeded: json['succeeded'] as bool?,
  );

  Map<String, dynamic> toJson() => {
    'data': providerData?.map((e) => e.toJson()).toList(),
    'currentPage': currentPage,
    'totalPages': totalPages,
    'totalCount': totalCount,
    'meta': meta,
    'pageSize': pageSize,
    'hasPreviousPage': hasPreviousPage,
    'hasNextPage': hasNextPage,
    'messages': messages,
    'succeeded': succeeded,
  };
}
