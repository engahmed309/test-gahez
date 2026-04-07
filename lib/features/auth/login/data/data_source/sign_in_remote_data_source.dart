import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../../../core/utils/functions/setup_service_locator.dart';
import '../../../../../../core/utils/network/api/network_api.dart';
import '../../../../../../core/utils/network/network_request.dart';
import '../../../../../../core/utils/network/network_utils.dart';
import '../models/sign_in_model/sign_in_model.dart';

typedef SignInResponse = Either<String, SignInModel>;

abstract class SignInRemoteDataSource {
  /// [identifier]: ممكن يكون Email أو PhoneNumber
  Future<SignInResponse> signIn({
    required String identifier,
    required String password,
  });
}

class SignInRemoteDataSourceImpl extends SignInRemoteDataSource {
  @override
  Future<SignInResponse> signIn({
    required String identifier,
    required String password,
  }) async {
    SignInResponse signInResponse = left("");

    // --- تمييز Email أو Phone ---
    final isEmail = _looksLikeEmail(identifier);
    final isPhone = !isEmail;

    final phoneNormalized = isPhone ? _normalizePhone(identifier) : null;

    // --- جسم الطلب: Email أو Phone فقط + Password ---
    final Map<String, dynamic> body = {
      "identifier": isEmail ? identifier : phoneNormalized,
      "Password": password,
    }..removeWhere((k, v) => v == null || (v is String && v.trim().isEmpty));

    await getIt<NetworkRequest>().requestFutureData<SignInModel>(
      Method.post,
      options: Options(contentType: Headers.jsonContentType), // JSON
      params: body,
      url: Api.doServerLoginApiCall,
      onSuccess: (data) {
        if (data.statusCode == 200) {
          signInResponse = right(data);
        } else {
          signInResponse = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        signInResponse = left(code.toString());
      },
    );

    return signInResponse;
  }

  bool _looksLikeEmail(String v) {
    return RegExp(r"^[^\s@]+@[^\s@]+\.[^\s@]+$").hasMatch(v);
  }

  String _normalizePhone(String v) {
    return v.replaceAll(RegExp(r"[^\d+]"), "");
  }
}
