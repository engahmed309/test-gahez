part of 'current_user_cubit.dart';

@immutable
sealed class CurrentUserState {
  const CurrentUserState();
  List<Object> get props => [];
}

final class CurrentUserInitial extends CurrentUserState {}

class CurrentUserLoading extends CurrentUserState {
  const CurrentUserLoading();
}

class CurrentUserSuccessful extends CurrentUserState {
  final CurrentUserModel user;

  const CurrentUserSuccessful(this.user);
}

class CurrentUserFailed extends CurrentUserState {
  final String message;
  const CurrentUserFailed(this.message);
}
