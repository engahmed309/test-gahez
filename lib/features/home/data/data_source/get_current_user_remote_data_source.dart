// ----------------- Get Categories -----------------
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:hive_flutter/adapters.dart';

import '../../../../core/utils/functions/setup_service_locator.dart';
import '../../../../core/utils/network/api/network_api.dart';
import '../../../../core/utils/network/network_request.dart';
import '../../../../core/utils/network/network_utils.dart';
import '../models/current_user_model/current_user_model.dart';
import '../models/get_all_providers_model/get_all_providers_model.dart';

typedef CurrentUserResponse = Either<String, CurrentUserModel>;

abstract class CurrentUserRemoteDataSource {
  Future<CurrentUserResponse> getCurrentUser();
}

class CurrentUserRemoteDataSourceImpl extends CurrentUserRemoteDataSource {
  @override
  Future<CurrentUserResponse> getCurrentUser() async {
    CurrentUserResponse currentUserResponse = left("");

    await getIt<NetworkRequest>().requestFutureData<CurrentUserModel>(
      Method.get,

      options: Options(
        contentType: Headers.jsonContentType,
        headers: {
          "Authorization":
              "Bearer ${Hive.box(kAccessTokenBox).get(kAccessTokenBox)}",
        },
      ), // JSON
      //   params: body,
      newBaseUrl: Api.mainAppUrl,
      url: Api.getCurrentUserApiCall,
      onSuccess: (data) {
        if (data.statusCode == 200) {
          currentUserResponse = right(data);
        } else {
          currentUserResponse = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        currentUserResponse = left(code.toString());
      },
    );

    return currentUserResponse;
  }
}

typedef GetAllProvidersResponse = Either<String, GetAllProvidersModel>;

abstract class GetAllProvidersRemoteDataSource {
  Future<GetAllProvidersResponse> getAllProviders({
    double? latitude,
    double? longitude,
    String? radius,
    String? pageNumber,
    String? pageSize,
    String? serviceCategoryId,
  });
}

class GetAllProvidersRemoteDataSourceImpl
    implements GetAllProvidersRemoteDataSource {
  const GetAllProvidersRemoteDataSourceImpl();

  // نبني الـURI ونضيف الـQueryString بنفسنا (زي Postman بالضبط)
  Uri _buildUri({
    required String base,
    required String path,
    double? latitude,
    double? longitude,
    String? radius,
    String? pageNumber,
    String? pageSize,
    String? serviceCategoryId,
  }) {
    final qp = <String, String>{};

    if (latitude != null) qp['Latitude'] = latitude.toString();
    if (longitude != null) qp['Longitude'] = longitude.toString();
    if (radius != null && radius.isNotEmpty) qp['Radius'] = radius;
    if (pageNumber != null && pageNumber.isNotEmpty) {
      qp['PageNumber'] = pageNumber;
    }
    if (pageSize != null && pageSize.isNotEmpty) qp['PageSize'] = pageSize;
    if (serviceCategoryId != null && serviceCategoryId.isNotEmpty) {
      qp['ServiceCategoryId'] = serviceCategoryId;
    }

    final baseUri = Uri.parse(base); // مثال: http://gahez.runasp.net
    final resolved = baseUri.resolve(path); // مثال: /api/providers/nearby
    return resolved.replace(queryParameters: qp.isEmpty ? null : qp);
  }

  @override
  Future<GetAllProvidersResponse> getAllProviders({
    double? latitude,
    double? longitude,
    String? radius,
    String? pageNumber,
    String? pageSize,
    String? serviceCategoryId,
  }) async {
    GetAllProvidersResponse responseEither = left("");

    // ابنِ الـURL كامل ومعاه الـparams في الـQuery
    final uri = _buildUri(
      base: Api.mainAppUrl,
      path: Api.getNearbyProvidersApiCall,
      latitude: latitude,
      longitude: longitude,
      radius: radius,
      pageNumber: pageNumber,
      pageSize: pageSize,
      serviceCategoryId: serviceCategoryId,
    );

    // debugPrint('GET ${uri.toString()}');

    await getIt<NetworkRequest>().requestFutureData<GetAllProvidersModel>(
      Method.get,
      newBaseUrl: '', // بنبعت URL كامل، فـ نسيب الـbase فاضي
      url: uri.toString(), // كل الكويري بارامز موجودة هنا
      params: null, // مهم: متبعتش Body في GET (كان سبب الـtype error)
      options: Options(headers: {'Accept': 'application/json'}),
      onSuccess: (data) {
        if (data.statusCode == 200) {
          responseEither = right(data);
        } else {
          responseEither = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        responseEither = left("$msg $code");
      },
    );

    return responseEither;
  }
}
