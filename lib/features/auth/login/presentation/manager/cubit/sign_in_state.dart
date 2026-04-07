part of 'sign_in_cubit.dart';

abstract class SignInState {
  const SignInState();
  List<Object> get props => [];
}

class SigInInitial extends SignInState {}

class SigInLoading extends SignInState {
  const SigInLoading();
}

class SigInSuccessful extends SignInState {
  final SignInModel user;

  const SigInSuccessful(this.user);
}

class SigInFailed extends SignInState {
  final String message;
  const SigInFailed(this.message);
}
