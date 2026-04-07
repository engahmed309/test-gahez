import 'package:image_picker/image_picker.dart';

import '../../data/data_source/create_service_remote_data_source.dart';

abstract class CreateServiceRepo {
  Future<CreateServiceResponse> createService({
    required String title,
    required String description,
    required String categoryId,
    String? providerId, // اختياري
    num? price, // اختياري
    List<XFile> images = const [], // هنختار أول صورة حالياً
    bool sendImagesArray = false, // لما الـ API يدعم Images[]
  });
}
