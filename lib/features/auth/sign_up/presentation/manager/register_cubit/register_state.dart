part of 'register_cubit.dart';

@immutable
sealed class RegisterState {
  const RegisterState();
  List<Object> get props => [];
}

final class RegisterInitial extends RegisterState {}

final class RegisterLoading extends RegisterState {
  const RegisterLoading();
}

final class RegisterSuccessful extends RegisterState {
  final SignInModel user;
  const RegisterSuccessful(this.user);
}

final class RegisterFailed extends RegisterState {
  final String message;
  const RegisterFailed(this.message);
}
