import 'package:bloc/bloc.dart';

import '../../../data/models/sign_in_model/sign_in_model.dart';
import '../../../domain/use_cases/sign_in_use_case.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this.signInUseCase) : super(SigInInitial());
  final SignInUseCase signInUseCase;
  Future<void> signIn({
    required String identifier,
    required String password,
  }) async {
    if (isClosed) return;
    emit(const SigInLoading());
    
    final result = await signInUseCase.call(
      identifier: identifier,
      password: password,
    );

    if (isClosed) return;
    emit(result.fold(SigInFailed.new, SigInSuccessful.new));
  }
}
