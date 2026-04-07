// get_categories_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../data/models/get_categories/get_categories.dart';
import '../../../domain/use_cases/get_categories_use_case.dart';

part 'get_categories_state.dart';

class GetCategoriesCubit extends Cubit<GetCategoriesState> {
  GetCategoriesCubit(this.getCategoriesUseCase) : super(GetCategoriesInitial());

  final GetCategoriesUseCase getCategoriesUseCase;

  // ✅ كاش محلي
  GetCategoriesModel? _cachedCategories;
  String selectedCategoryId = 'All';

  Future<void> getCategories({bool force = false}) async {
    if (isClosed) return;
    
    if (!force && _cachedCategories != null) {
      if (isClosed) return;
      emit(GetCategoriesSuccessful(_cachedCategories!));
      return;
    }

    if (isClosed) return;
    emit(const GetCategoriesLoading());
    
    final result = await getCategoriesUseCase.call();

    if (isClosed) return;
    result.fold((err) {
      if (isClosed) return;
      emit(GetCategoriesFailed(err));
    }, (data) {
      _cachedCategories = data; // ✅ خزّن الكاش
      if (isClosed) return;
      emit(GetCategoriesSuccessful(data));
    });
  }

  // ✅ الاختيار لا يعمل أي API call
  void selectCategory(String id) {
    if (isClosed) return;
    selectedCategoryId = id;

    if (_cachedCategories != null) {
      // إعادة إصدار نفس الحالة مع الكاش → Rebuild فقط
      if (isClosed) return;
      emit(GetCategoriesSuccessful(_cachedCategories!));
    } else {
      if (isClosed) return;
      emit(state);
    }
  }
}
