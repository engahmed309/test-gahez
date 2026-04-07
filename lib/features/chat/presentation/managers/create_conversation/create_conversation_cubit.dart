import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../data/models/create_conversation_model/create_conversation_model.dart';
import '../../../domain/use_cases/create_conversation_use_case.dart';

part 'create_conversation_state.dart';

class CreateConversationCubit extends Cubit<CreateConversationState> {
  CreateConversationCubit(this.createConversationUseCase)
    : super(CreateConversationInitial());

  CreateConversationUseCase createConversationUseCase;

  Future<void> createConversation({
    required String userId,
    required String providerId,
  }) async {
    if (isClosed) return;
    emit(CreateConversationLoading());
    
    final response = await createConversationUseCase.call(
      userId: userId,
      providerId: providerId,
    );

    if (isClosed) return;
    emit(
      response.fold(
        CreateConversationFailed.new,
        CreateConversationSuccessful.new,
      ),
    );
  }
}
