import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gahez_egypt/features/services/data/models/create_service_model.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/utils/constants.dart';
import '../../../../core/utils/functions/setup_service_locator.dart';
import '../../../../core/utils/network/api/network_api.dart';
import '../../../../core/utils/network/network_request.dart';
import '../../../../core/utils/network/network_utils.dart';
import '../../../home/domain/entity/current_user_entity.dart';

typedef CreateServiceResponse = Either<String, CreateServiceModel>;

abstract class CreateServiceRemoteDataSource {
  Future<CreateServiceResponse> createService({
    required String title,
    required String description,
    required String categoryId,
    String? providerId, // اختياري
    num? price, // اختياري
    List<XFile> images = const [], // هنبعت أول صورة حالياً
    bool sendImagesArray = false, // لو الـ API اتحدث لدعم مصفوفة Images[]
  });
}

class CreateServiceRemoteDataSourceImpl extends CreateServiceRemoteDataSource {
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
    CreateServiceResponse createServiceResponse = left("");

    // 1) ابنِ الـ FormData
    final form = FormData();

    // حقول نصية أساسية
    form.fields.addAll([
      MapEntry('Title', title),
      MapEntry('Description', description),
      MapEntry(
        'UserId',
        Hive.box<CurrentUserEntity>(
          kCurrentUserBox,
        ).get(kCurrentUserBox)!.id.toString(),
      ),
      MapEntry('CategoryId', categoryId),
    ]);

    // حقول اختيارية
    if (providerId != null && providerId.isNotEmpty) {
      form.fields.add(MapEntry('ProviderId', providerId));
    }
    if (price != null) {
      form.fields.add(MapEntry('Price', price.toString()));
    }

    if (images.isNotEmpty) {
      final first = images.first;

      form.files.add(
        MapEntry(
          'Images',
          await MultipartFile.fromFile(
            first.path,
            filename: first.name,
            // contentType: DioMediaType.parse('image/jpeg'),
          ),
        ),
      );

      if (sendImagesArray) {
        for (final x in images) {
          form.files.add(
            MapEntry(
              'Images[]',
              await MultipartFile.fromFile(x.path, filename: x.name),
            ),
          );
        }
      }
    }

    // 2) نفّذ الطلب كـ multipart/form-data
    await getIt<NetworkRequest>().requestFutureData<CreateServiceModel>(
      Method.post,
      isFormData: true,
      formData: form,
      options: Options(
        contentType: Headers.multipartFormDataContentType,
        headers: {},
      ),
      newBaseUrl: Api.mainAppUrl,
      url: Api.createServiceApiCall,
      onSuccess: (data) {
        if (data.statusCode == 200 && data.succeeded == true) {
          createServiceResponse = right(data);
        } else {
          createServiceResponse = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        createServiceResponse = left('$msg (code: $code)');
      },
    );

    return createServiceResponse;
  }
}
