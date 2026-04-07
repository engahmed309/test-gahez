// lib/features/providers/presentation/manager/get_all_providers_cubit/get_all_providers_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../data/models/get_all_providers_model/get_all_providers_model.dart';
import '../../../domain/use_cases/get_all_providers_use_case.dart';

part 'get_all_providers_state.dart';

class GetAllProvidersCubit extends Cubit<GetAllProvidersState> {
  final GetAllProvidersUseCase getAllProvidersUseCase;

  GetAllProvidersCubit(this.getAllProvidersUseCase)
    : super(GetAllProvidersInitial());

  Future<void> getAllProviders({
    double? latitude,
    double? longitude,
    String? radius,
    String? pageNumber,
    String? pageSize,
    String? serviceCategoryId,
  }) async {
    if (isClosed) return;
    emit(const GetAllProvidersLoading());

    final result = await getAllProvidersUseCase.call(
      latitude: latitude,
      longitude: longitude,
      radius: radius,
      pageNumber: pageNumber,
      pageSize: pageSize,
      serviceCategoryId: serviceCategoryId,
    );

    if (isClosed) return;
    emit(result.fold(GetAllProvidersFailed.new, GetAllProvidersSuccessful.new));
  }
}
