import '../../data/data_source/get_current_user_remote_data_source.dart';
import '../../data/models/get_all_providers_model/get_all_providers_model.dart';
import '../repo/get_current_user_repo.dart';

abstract class UseCase<Type> {
  Future<GetAllProvidersResponse> call({
    double? latitude,
    double? longitude,
    String? radius,
    String? pageNumber,
    String? pageSize,
    String? serviceCategoryId,
  });
}

class GetAllProvidersUseCase extends UseCase<GetAllProvidersModel> {
  final GetAllProvidersRepo repo;

  GetAllProvidersUseCase(this.repo);

  @override
  Future<GetAllProvidersResponse> call({
    double? latitude,
    double? longitude,
    String? radius,
    String? pageNumber,
    String? pageSize,
    String? serviceCategoryId,
  }) async {
    return await repo.getAllProviders(
      latitude: latitude,
      longitude: longitude,
      radius: radius,
      pageNumber: pageNumber,
      pageSize: pageSize,
      serviceCategoryId: serviceCategoryId,
    );
  }
}
