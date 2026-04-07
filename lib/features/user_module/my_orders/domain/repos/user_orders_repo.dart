// -----------Send message repo
import '../../data/data_source/user_orders_remote_data_source.dart';

abstract class UserOrdersRepo {
  Future<UserOrdersResponse> getUserOrders({required String userId});
}
