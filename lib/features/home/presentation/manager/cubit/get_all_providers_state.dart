// lib/features/providers/presentation/manager/get_all_providers_cubit/get_all_providers_state.dart
part of 'get_all_providers_cubit.dart';

@immutable
sealed class GetAllProvidersState {
  const GetAllProvidersState();
}

final class GetAllProvidersInitial extends GetAllProvidersState {}

class GetAllProvidersLoading extends GetAllProvidersState {
  const GetAllProvidersLoading();
}

class GetAllProvidersSuccessful extends GetAllProvidersState {
  final GetAllProvidersModel providers;
  const GetAllProvidersSuccessful(this.providers);
}

class GetAllProvidersFailed extends GetAllProvidersState {
  final String message;
  const GetAllProvidersFailed(this.message);
}
