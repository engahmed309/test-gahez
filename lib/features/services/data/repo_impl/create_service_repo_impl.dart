// lib/features/services/data/repo/create_service_repo_impl.dart
import 'package:image_picker/image_picker.dart';

import '../../domain/repos/create_service_repo.dart';
import '../data_source/create_service_remote_data_source.dart';

class CreateServiceRepoImpl extends CreateServiceRepo {
  final CreateServiceRemoteDataSource remoteDataSource;

  CreateServiceRepoImpl(this.remoteDataSource);

  @override
  Future<CreateServiceResponse> createService({
    required String title,
    required String description,
    required String categoryId,
    String? providerId,
    num? price,
    List<XFile> images = const [],
    bool sendImagesArray = false,
  }) async {
    return await remoteDataSource.createService(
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
