import '../../data/data_source/sign_in_remote_data_source.dart';

abstract class SignInRepo {
  Future<SignInResponse> signIn({
    required String identifier,
    required String password,
  });
}
