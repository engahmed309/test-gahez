import 'package:dartz/dartz.dart';

import '../../../login/data/models/sign_in_model/sign_in_model.dart';
import '../repos/register_repo.dart';

typedef RegisterResponse = Either<String, SignInModel>;

/// نفس ستايل SignInUseCase
abstract class UseCase<type> {
  Future<RegisterResponse> call({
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
    // Provider extras (اختياري هنا — لكن مطلوبة فعليًا لو بروفايدر)
    String? specialization,
    String? yearsOfExperience,
    String? businessNames,
    String? businessDescription,
    String? businessAddress,
    String? gender,
  });
}

class RegisterUseCase extends UseCase<SignInModel> {
  final RegisterRepo registerRepo;
  RegisterUseCase(this.registerRepo);

  @override
  Future<RegisterResponse> call({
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
    String? specialization,
    String? yearsOfExperience,
    String? businessNames,
    String? businessDescription,
    String? businessAddress,
    String? gender,
  }) async {
    final wantsProvider =
        specialization != null ||
        yearsOfExperience != null ||
        businessNames != null ||
        businessDescription != null ||
        businessAddress != null ||
        gender != null;

    if (wantsProvider) {
      // تأكيد وجود كل حقول البروفايدر
      if (specialization == null ||
          yearsOfExperience == null ||
          businessNames == null ||
          businessDescription == null ||
          businessAddress == null ||
          gender == null) {
        return left('حقول البروفايدر مطلوبة بالكامل.');
      }

      return await registerRepo.registerProvider(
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
        businessNames: businessNames,
        businessDescription: businessDescription,
        businessAddress: businessAddress,
        gender: gender,
      );
    }

    // User
    return await registerRepo.registerUser(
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
}
