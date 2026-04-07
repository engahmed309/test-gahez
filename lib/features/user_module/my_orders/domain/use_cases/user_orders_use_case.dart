import '../../data/data_source/user_orders_remote_data_source.dart';
import '../../data/models/user_orders_model/user_orders_model.dart';
import '../repos/user_orders_repo.dart';

abstract class UseCase<type> {
  Future<UserOrdersResponse> call({required String userId});
}

class UserOrdersUseCase extends UseCase<UserOrdersModel> {
  final UserOrdersRepo userOrdersRepo;
  UserOrdersUseCase(this.userOrdersRepo);

  @override
  Future<UserOrdersResponse> call({required String userId}) async {
    return await userOrdersRepo.getUserOrders(userId: userId);
  }
}
