import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../login/data/models/sign_in_model/sign_in_model.dart';
import '../../../domain/use_cases/register_use_case.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.registerUseCase) : super(RegisterInitial());

  final RegisterUseCase registerUseCase;

  Future<void> registerUser({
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
    if (isClosed) return;
    emit(const RegisterLoading());

    final missing = _missingFiles([
      ('AvatarUrl', avatarLocalPath),
      ('IdImageFront', idImageFrontPath),
      ('IdImageBack', idImageBackPath),
    ]);
    if (missing != null) {
      if (isClosed) return;
      // Note: Translation key will be used in UI layer
      emit(RegisterFailed('file_missing:$missing'));
      return;
    }

    final result = await registerUseCase.call(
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

    if (isClosed) return;
    emit(result.fold(RegisterFailed.new, RegisterSuccessful.new));
  }

  Future<void> registerProvider({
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
    // 🆕 إضافات البروفايدر
    required String businessNames,
    required String businessDescription,
    required String businessAddress,
    required String gender,
  }) async {
    if (isClosed) return;
    emit(const RegisterLoading());

    final missing = _missingFiles([
      ('AvatarUrl', avatarLocalPath),
      ('IdImageFront', idImageFrontPath),
      ('IdImageBack', idImageBackPath),
    ]);
    if (missing != null) {
      if (isClosed) return;
      // Note: Translation key will be used in UI layer
      emit(RegisterFailed('file_missing:$missing'));
      return;
    }

    final result = await registerUseCase.call(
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

    if (isClosed) return;
    emit(result.fold(RegisterFailed.new, RegisterSuccessful.new));
  }

  String? _missingFiles(List<(String, String)> requiredFiles) {
    for (final (field, path) in requiredFiles) {
      if (path.trim().isEmpty) return field;
    }
    return null;
  }
}
