import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../data/models/chat_messages_model/chat_messages_model.dart';
import '../../../domain/use_cases/get_chat_messages_use_case.dart';

part 'chat_messages_state.dart';

class ChatMessagesCubit extends Cubit<ChatMessagesState> {
  ChatMessagesCubit(this.chatMessagesUseCase) : super(ChatMessagesInitial());

  ChatMessagesUseCase chatMessagesUseCase;

  Future<void> getChatMessages({
    required String userId,
    required String conversationId,
  }) async {
    if (isClosed) return;
    emit(const ChatMessagesLoading());
    
    final result = await chatMessagesUseCase.call(
      conversationId: conversationId,
      userId: userId,
    );

    if (isClosed) return;
    emit(result.fold(ChatMessagesFailed.new, ChatMessagesSuccessful.new));
  }
}
