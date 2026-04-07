import '../../domain/repo/get_current_user_repo.dart';
import '../data_source/get_current_user_remote_data_source.dart';

class CurrentUserRepoImpl extends CurrentUserRepo {
  final CurrentUserRemoteDataSource currentUserRemoteDataSource;

  CurrentUserRepoImpl(this.currentUserRemoteDataSource);

  @override
  Future<CurrentUserResponse> getCurrentUser() async {
    var userData = await currentUserRemoteDataSource.getCurrentUser();
    return userData;
  }
}

// -------- get all providers repo impl
class GetAllProvidersRepoImpl extends GetAllProvidersRepo {
  final GetAllProvidersRemoteDataSource remoteDataSource;

  GetAllProvidersRepoImpl(this.remoteDataSource);

  @override
  Future<GetAllProvidersResponse> getAllProviders({
    double? latitude,
    double? longitude,
    String? radius,
    String? pageNumber,
    String? pageSize,
    String? serviceCategoryId,
  }) async {
    return await remoteDataSource.getAllProviders(
      latitude: latitude,
      longitude: longitude,
      radius: radius,
      pageNumber: pageNumber,
      pageSize: pageSize,
      serviceCategoryId: serviceCategoryId,
    );
  }
}
