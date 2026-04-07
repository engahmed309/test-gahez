import '../../data/data_source/chat_remote_data_source.dart';
import '../../data/models/send_message_model/send_message_model.dart';
import '../repos/chats_repos.dart';

abstract class UseCase<type> {
  Future<SendMessageResponse> call({
    required String conversationId,
    required String senderId,
    required String message,
  });
}

class SendMessageUseCase extends UseCase<SendMessageModel> {
  final SendMessageRepo sendMessageRepo;
  SendMessageUseCase(this.sendMessageRepo);

  @override
  Future<SendMessageResponse> call({
    required String conversationId,
    required String senderId,
    required String message,
  }) async {
    return await sendMessageRepo.sendMessage(
      conversationId: conversationId,
      senderId: senderId,
      message: message,
    );
  }
}
