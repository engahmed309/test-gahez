import '../../data/data_source/get_current_user_remote_data_source.dart';
import '../../data/models/current_user_model/current_user_model.dart';
import '../repo/get_current_user_repo.dart';

abstract class UseCase<type> {
  Future<CurrentUserResponse> call();
}

class CurrentUserUseCase extends UseCase<CurrentUserModel> {
  final CurrentUserRepo currentUserRepo;
  CurrentUserUseCase(this.currentUserRepo);

  @override
  Future<CurrentUserResponse> call() async {
    return await currentUserRepo.getCurrentUser();
  }
}
