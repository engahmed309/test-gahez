import '../../data/data_source/register_remote_data_source.dart';

abstract class RegisterRepo {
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
  });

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
    // 🆕 حقول إضافية للبروفايدر
    required String businessNames,
    required String businessDescription,
    required String businessAddress,
    required String gender,
  });
}

abstract class GetCategoriesRepo {
  Future<GetCategoriesResponse> getCategories();
}
