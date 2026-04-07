import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../data/models/send_message_model/send_message_model.dart';
import '../../../domain/use_cases/send_message_use_case.dart';

part 'send_message_state.dart';

class SendMessageCubit extends Cubit<SendMessageState> {
  SendMessageCubit(this.sendMessageUseCase) : super(SendMessageInitial());
  SendMessageUseCase sendMessageUseCase;

  Future<void> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  }) async {
    if (isClosed) return;
    emit(SendMessageLoading());
    
    final response = await sendMessageUseCase.call(
      conversationId: conversationId,
      senderId: senderId,
      message: message,
    );

    if (isClosed) return;
    emit(response.fold(SendMessageFailed.new, SendMessageSuccessful.new));
  }
}
