import '../../domain/repos/sign_in_repo.dart';
import '../data_source/sign_in_remote_data_source.dart';

class SignInRepoImpl extends SignInRepo {
  final SignInRemoteDataSource signInRemoteDataSource;

  SignInRepoImpl(this.signInRemoteDataSource);

  @override
  Future<SignInResponse> signIn({
    required String identifier,
    required String password,
  }) async {
    var userData = await signInRemoteDataSource.signIn(
      identifier: identifier,
      password: password,
    );
    return userData;
  }
}
