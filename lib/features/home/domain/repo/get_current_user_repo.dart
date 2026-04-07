import '../../data/data_source/get_current_user_remote_data_source.dart';

abstract class CurrentUserRepo {
  Future<CurrentUserResponse> getCurrentUser();
}

abstract class GetAllProvidersRepo {
  Future<GetAllProvidersResponse> getAllProviders({
    double? latitude,
    double? longitude,
    String? radius,
    String? pageNumber,
    String? pageSize,
    String? serviceCategoryId,
  });
}
