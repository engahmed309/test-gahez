import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';

import '../../../data/models/create_service_model.dart';
import '../../../domain/use_cases/create_service_use_case.dart';

part 'create_service_state.dart';

class CreateServiceCubit extends Cubit<CreateServiceState> {
  CreateServiceCubit(this.createServiceUseCase)
    : super(const CreateServiceInitial());

  final CreateServiceUseCase createServiceUseCase;

  Future<void> createService({
    required String title,
    required String description,
    required String categoryId,
    String? providerId, // اختياري
    num? price, // اختياري
    List<XFile> images =
        const [], // هنبعت الليست (حالياً أول صورة فقط في الـ API)
    bool sendImagesArray = false, // لما الـ API يدعم Images[]
  }) async {
    if (isClosed) return;
    emit(const CreateServiceLoading());

    final result = await createServiceUseCase.call(
      title: title,
      description: description,
      categoryId: categoryId,
      providerId: providerId,
      price: price,
      images: images,
      sendImagesArray: sendImagesArray,
    );

    if (isClosed) return;
    emit(
      result.fold(
        (err) => CreateServiceFailed(err),
        (ok) => CreateServiceSuccessful(ok),
      ),
    );
  }
}
