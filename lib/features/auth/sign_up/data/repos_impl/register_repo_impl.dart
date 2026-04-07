import '../../domain/repos/register_repo.dart';
import '../data_source/register_remote_data_source.dart';

class RegisterRepoImpl extends RegisterRepo {
  final RegisterRemoteDataSource registerRemoteDataSource;

  RegisterRepoImpl(this.registerRemoteDataSource);

  @override
  Future<RegisterResponse> registerUser({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
    required String confirmPassword,
    required String nationalId,
    required DateTime dateOfBirth,
    required bool isOver18Confirmed,
    required String address,
    required double latitude,
    required double longitude,
    required String avatarLocalPath,
    required String idImageFrontPath,
    required String idImageBackPath,
  }) async {
    return await registerRemoteDataSource.registerUser(
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
      confirmPassword: confirmPassword,
      nationalId: nationalId,
      dateOfBirth: dateOfBirth,
      isOver18Confirmed: isOver18Confirmed,
      address: address,
      latitude: latitude,
      longitude: longitude,
      avatarLocalPath: avatarLocalPath,
      idImageFrontPath: idImageFrontPath,
      idImageBackPath: idImageBackPath,
    );
  }

  @override
  Future<RegisterResponse> registerProvider({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
    required String confirmPassword,
    required String nationalId,
    required DateTime dateOfBirth,
    required bool isOver18Confirmed,
    required String address,
    required double latitude,
    required double longitude,
    required String avatarLocalPath,
    required String idImageFrontPath,
    required String idImageBackPath,
    required String specialization,
    required String yearsOfExperience,
    // ✅ حقول جديدة للبروفايدر
    required String businessNames,
    required String businessDescription,
    required String businessAddress,
    required String gender,
  }) async {
    return await registerRemoteDataSource.registerProvider(
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
      confirmPassword: confirmPassword,
      nationalId: nationalId,
      dateOfBirth: dateOfBirth,
      isOver18Confirmed: isOver18Confirmed,
      address: address,
      latitude: latitude,
      longitude: longitude,
      avatarLocalPath: avatarLocalPath,
      idImageFrontPath: idImageFrontPath,
      idImageBackPath: idImageBackPath,
      specialization: specialization,
      yearsOfExperience: yearsOfExperience,
      // تمرير الحقول الجديدة
      businessNames: businessNames,
      businessDescription: businessDescription,
      businessAddress: businessAddress,
      gender: gender,
    );
  }
}

class GetCategoriesRepoImpl extends GetCategoriesRepo {
  final GetCategoriesRemoteDataSource getCategoriesRemoteDataSource;

  GetCategoriesRepoImpl(this.getCategoriesRemoteDataSource);

  @override
  Future<GetCategoriesResponse> getCategories() async {
    return await getCategoriesRemoteDataSource.getCategories();
  }
}
