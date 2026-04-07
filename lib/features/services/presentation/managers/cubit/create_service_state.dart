part of 'create_service_cubit.dart';

@immutable
sealed class CreateServiceState {
  const CreateServiceState();
}

final class CreateServiceInitial extends CreateServiceState {
  const CreateServiceInitial();
}

final class CreateServiceLoading extends CreateServiceState {
  const CreateServiceLoading();
}

final class CreateServiceSuccessful extends CreateServiceState {
  final CreateServiceModel response;
  const CreateServiceSuccessful(this.response);
}

final class CreateServiceFailed extends CreateServiceState {
  final String message;
  const CreateServiceFailed(this.message);
}
