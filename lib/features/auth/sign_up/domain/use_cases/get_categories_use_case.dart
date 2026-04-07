import 'package:dartz/dartz.dart';

import '../../data/models/get_categories/get_categories.dart';
import '../repos/register_repo.dart';

typedef GetCategoriesResponse = Either<String, GetCategoriesModel>;

/// نفس ستايل SignInUseCase
abstract class UseCase<type> {
  Future<GetCategoriesResponse> call();
}

class GetCategoriesUseCase extends UseCase<GetCategoriesModel> {
  final GetCategoriesRepo getCategoriesRepo;
  GetCategoriesUseCase(this.getCategoriesRepo);

  @override
  Future<GetCategoriesResponse> call() async {
    return await getCategoriesRepo.getCategories();
  }
}
