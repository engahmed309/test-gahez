part of 'user_orders_cubit.dart';

@immutable
sealed class UserOrdersState {
  const UserOrdersState();
  List<Object> get props => [];
}

final class UserOrdersInitial extends UserOrdersState {}

class UserOrdersLoading extends UserOrdersState {
  const UserOrdersLoading();
}

class UserOrdersSuccessful extends UserOrdersState {
  final UserOrdersModel userOrdersModel;

  const UserOrdersSuccessful(this.userOrdersModel);
}

class UserOrdersFailed extends UserOrdersState {
  final String message;
  const UserOrdersFailed(this.message);
}
