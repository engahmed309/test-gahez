import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../data/models/user_orders_model/user_orders_model.dart';
import '../../../domain/use_cases/user_orders_use_case.dart';

part 'user_orders_state.dart';

class UserOrdersCubit extends Cubit<UserOrdersState> {
  UserOrdersCubit(this.userOrderUseCase) : super(UserOrdersInitial());
  final UserOrdersUseCase userOrderUseCase;

  Future<void> getUserOrders({required String userId}) async {
    if (isClosed) return; // حماية مبكرة
    emit(const UserOrdersLoading());

    final result = await userOrderUseCase.call(userId: userId);

    if (isClosed) return; // حماية بعد الـ await
    emit(result.fold(UserOrdersFailed.new, UserOrdersSuccessful.new));
  }
}
