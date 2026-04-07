import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../../../../core/utils/functions/setup_service_locator.dart';
import '../../../../../../../core/utils/network/api/network_api.dart';
import '../../../../../../../core/utils/network/network_request.dart';
import '../../../../../../../core/utils/network/network_utils.dart';
import '../../../login/data/models/sign_in_model/sign_in_model.dart';
import '../models/get_categories/get_categories.dart';

typedef RegisterResponse = Either<String, SignInModel>;

abstract class RegisterRemoteDataSource {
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
    required String avatarLocalPath, // إجباري
    required String idImageFrontPath, // إجباري
    required String idImageBackPath, // إجباري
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
    required String yearsOfExperience, // حسب البوستمان Text
    // الحقول الجديدة للبروفايدر:
    required String businessNames,
    required String businessDescription,
    required String businessAddress,
    required String gender,
  });
}

class RegisterRemoteDataSourceImpl extends RegisterRemoteDataSource {
  final _request = getIt<NetworkRequest>();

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
    return _register(
      endpoint: Api.registerUserApiCall,
      form: await _baseFormData(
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
      ),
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
    // NEW:
    required String businessNames,
    required String businessDescription,
    required String businessAddress,
    required String gender,
  }) async {
    final form = await _baseFormData(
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

    // حقول البروفايدر الإضافية (زي البوستمان)
    form.fields.addAll([
      // MapEntry('Specialization', specialization),
      MapEntry('YearsOfExperience', yearsOfExperience.toString()),
      // MapEntry('BusinessNames', businessNames),
      MapEntry('BusinessDescription', businessDescription),
      MapEntry('BusinessAddress', businessAddress),
      MapEntry('Gender', gender),
    ]);

    final businessNamesList = businessNames
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    for (final name in businessNamesList) {
      form.fields.add(MapEntry('BusinessNames', name)); // أو 'BusinessNames[]'
    }

    return _register(endpoint: Api.registerProviderApiCall, form: form);
  }

  // ----------------- Helpers -----------------

  Future<RegisterResponse> _register({
    required String endpoint,
    required FormData form,
  }) async {
    RegisterResponse response = left("");

    await _request.requestFutureData<SignInModel>(
      Method.post,
      url: endpoint,
      isFormData: true, // مهم
      formData: form, // مهم
      options: Options(contentType: Headers.multipartFormDataContentType),
      onSuccess: (data) {
        if (data.statusCode == 200) {
          response = right(data);
        } else {
          response = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        response = left('Error $code: $msg');
      },
    );

    return response;
  }

  Future<FormData> _baseFormData({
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
    final normalizedPhone = _normalizePhone(phoneNumber);

    final formMap = <String, dynamic>{
      'FullName': fullName.trim(),
      'Email': email.trim(),
      'PhoneNumber': normalizedPhone,
      'Password': password,
      'ConfirmPassword': confirmPassword,
      'NationalId': nationalId.trim(),
      'DateOfBirth': dateOfBirth.toUtc().toIso8601String(),
      'IsOver18Confirmed': isOver18Confirmed.toString(),
      'Address': address,
      'Latitude': latitude.toString(),
      'Longitude': longitude.toString(),
    };

    final form = FormData.fromMap(formMap);

    // الصور (إجباري)
    await _addFile(form, field: 'AvatarUrl', path: avatarLocalPath);
    await _addFile(form, field: 'IdImageFront', path: idImageFrontPath);
    await _addFile(form, field: 'IdImageBack', path: idImageBackPath);

    return form;
  }

  Future<void> _addFile(
    FormData form, {
    required String field,
    required String path,
  }) async {
    if (path.trim().isEmpty) {
      throw ArgumentError('$field is required but was empty');
    }
    final file = await MultipartFile.fromFile(
      path,
      filename: path.split(Platform.pathSeparator).last,
    );
    form.files.add(MapEntry(field, file));
  }

  String _normalizePhone(String v) => v.replaceAll(RegExp(r'[^\d+]'), '');
}

// ----------------- Get Categories -----------------
typedef GetCategoriesResponse = Either<String, GetCategoriesModel>;

abstract class GetCategoriesRemoteDataSource {
  Future<GetCategoriesResponse> getCategories();
}

class GetCategoriesRemoteDataSourceImpl extends GetCategoriesRemoteDataSource {
  @override
  Future<GetCategoriesResponse> getCategories() async {
    GetCategoriesResponse getCategoriesResponse = left("");

    await getIt<NetworkRequest>().requestFutureData<GetCategoriesModel>(
      Method.get,
      options: Options(contentType: Headers.jsonContentType), // JSON
      //   params: body,
      newBaseUrl: Api.mainAppUrl,
      url: Api.getCategoriesApiCall,
      onSuccess: (data) {
        if (data.statusCode == 200) {
          getCategoriesResponse = right(data);
        } else {
          getCategoriesResponse = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        getCategoriesResponse = left(code.toString());
      },
    );

    return getCategoriesResponse;
  }
}
