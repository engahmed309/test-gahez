import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../../core/utils/functions/setup_service_locator.dart';
import '../../../../../core/utils/network/api/network_api.dart';
import '../../../../../core/utils/network/network_request.dart';
import '../../../../../core/utils/network/network_utils.dart';
import '../models/user_orders_model/user_orders_model.dart';

typedef UserOrdersResponse = Either<String, UserOrdersModel>;

abstract class UserOrdersRemoteDataSource {
  Future<UserOrdersResponse> getUserOrders(final String userId);
}

class UserOrdersRemoteDataSourceImpl extends UserOrdersRemoteDataSource {
  @override
  Future<UserOrdersResponse> getUserOrders(final String userId) async {
    UserOrdersResponse userOrdersResponse = left("");

    await getIt<NetworkRequest>().requestFutureData<UserOrdersModel>(
      Method.get,

      options: Options(
        contentType: Headers.jsonContentType,
        headers: {},
      ), // JSON
      //   params: body,
      //  queryParams: {"UserId": userId},
      newBaseUrl: Api.mainAppUrl,
      url: "${Api.getUserOrdersApiCall}/$userId",
      onSuccess: (data) {
        if (data.statusCode == 200) {
          userOrdersResponse = right(data);
        } else {
          userOrdersResponse = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        userOrdersResponse = left(code.toString());
      },
    );

    return userOrdersResponse;
  }
}
