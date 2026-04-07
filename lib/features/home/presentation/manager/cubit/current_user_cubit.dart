import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../data/models/current_user_model/current_user_model.dart';
import '../../../domain/use_cases/get_current_user_use_case.dart';

part 'current_user_state.dart';

class CurrentUserCubit extends Cubit<CurrentUserState> {
  CurrentUserCubit(this.currentUserUseCase) : super(CurrentUserInitial());
  final CurrentUserUseCase currentUserUseCase;
  Future<void> getCurrentUser() async {
    if (isClosed) return;
    emit(const CurrentUserLoading());
    
    final result = await currentUserUseCase.call();

    if (isClosed) return;
    emit(result.fold(CurrentUserFailed.new, CurrentUserSuccessful.new));
  }
}
