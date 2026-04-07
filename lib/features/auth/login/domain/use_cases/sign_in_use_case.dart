import '../../data/data_source/sign_in_remote_data_source.dart';
import '../../data/models/sign_in_model/sign_in_model.dart';
import '../repos/sign_in_repo.dart';

abstract class UseCase<type> {
  Future<SignInResponse> call({
    required String identifier,
    required String password,
  });
}

class SignInUseCase extends UseCase<SignInModel> {
  final SignInRepo signInRepo;
  SignInUseCase(this.signInRepo);

  @override
  Future<SignInResponse> call({
    required String identifier,
    required String password,
  }) async {
    return await signInRepo.signIn(identifier: identifier, password: password);
  }
}
