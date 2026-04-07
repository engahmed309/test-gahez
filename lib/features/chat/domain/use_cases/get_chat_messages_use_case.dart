import '../../data/data_source/chat_remote_data_source.dart';
import '../../data/models/chat_messages_model/chat_messages_model.dart';
import '../repos/chats_repos.dart';

abstract class UseCase<type> {
  Future<ChatMessagesResponse> call({
    required String conversationId,
    required String userId,
  });
}

class ChatMessagesUseCase extends UseCase<ChatMessagesModel> {
  final ChatMessagesRepo chatMessagesRepo;
  ChatMessagesUseCase(this.chatMessagesRepo);

  @override
  Future<ChatMessagesResponse> call({
    required String conversationId,
    required String userId,
  }) async {
    return await chatMessagesRepo.getChatMessages(
      conversationId: conversationId,
      userId: userId,
    );
  }
}
