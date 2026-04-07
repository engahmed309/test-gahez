// lib/features/services/domain/usecases/create_service_use_case.dart

import 'package:image_picker/image_picker.dart';

import '../../data/data_source/create_service_remote_data_source.dart';
import '../../data/models/create_service_model.dart';
import '../repos/create_service_repo.dart';

/// حافظنا على نفس الستايل: abstract UseCase ثم CreateServiceUseCase يمتدّ منه
abstract class UseCase<Type> {
  Future<CreateServiceResponse> call({
    required String title,
    required String description,
    required String categoryId,
    String? providerId,
    num? price,
    List<XFile> images = const [],
    bool sendImagesArray = false,
  });
}

class CreateServiceUseCase extends UseCase<CreateServiceModel> {
  final CreateServiceRepo repo;

  CreateServiceUseCase(this.repo);

  @override
  Future<CreateServiceResponse> call({
    required String title,
    required String description,
    required String categoryId,
    String? providerId,
    num? price,
    List<XFile> images = const [],
    bool sendImagesArray = false,
  }) async {
    return await repo.createService(
      title: title,
      description: description,
      categoryId: categoryId,
      providerId: providerId,
      price: price,
      images: images,
      sendImagesArray: sendImagesArray,
    );
  }
}
