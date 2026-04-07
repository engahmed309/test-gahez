import '../../domain/repos/user_orders_repo.dart';
import '../data_source/user_orders_remote_data_source.dart';

class UserOrdersRepoImpl extends UserOrdersRepo {
  final UserOrdersRemoteDataSource userOrdersRemoteDataSource;

  UserOrdersRepoImpl(this.userOrdersRemoteDataSource);

  @override
  Future<UserOrdersResponse> getUserOrders({required String userId}) async {
    var userData = await userOrdersRemoteDataSource.getUserOrders(userId);
    return userData;
  }
}
