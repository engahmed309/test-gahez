import 'package:bloc/bloc.dart';
import 'package:gahez_egypt/features/chat/domain/use_cases/get_conversations_use_case.dart';
import 'package:meta/meta.dart';

import '../../../data/models/conversations_model/conversations_model.dart';

part 'conversations_state.dart';

class ConversationsCubit extends Cubit<ConversationsState> {
  ConversationsCubit(this.conversationsUseCase) : super(ConversationsInitial());
  ConversationsUseCase conversationsUseCase;

  Future<void> getConversations(final String userId) async {
    if (isClosed) return;
    emit(const ConversationsLoading());
    
    final result = await conversationsUseCase.call(userId);

    if (isClosed) return;
    emit(result.fold(ConversationsFailed.new, ConversationsSuccessful.new));
  }
}
