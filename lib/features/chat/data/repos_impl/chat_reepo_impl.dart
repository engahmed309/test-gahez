import '../../domain/repos/chats_repos.dart';
import '../data_source/chat_remote_data_source.dart';

class ConversationsRepoImpl extends ConversationsRepo {
  final ConversationsRemoteDataSource conversationsRemoteDataSource;

  ConversationsRepoImpl(this.conversationsRemoteDataSource);

  @override
  Future<ConversationsResponse> getConversations(final String userId) async {
    var userData = await conversationsRemoteDataSource.getConversations(userId);
    return userData;
  }
}

// ----------- chat messages repo impl
class ChatMessagesRepoImpl extends ChatMessagesRepo {
  final ChatMessagesRemoteDataSource chatMessagesRemoteDataSource;

  ChatMessagesRepoImpl(this.chatMessagesRemoteDataSource);

  @override
  Future<ChatMessagesResponse> getChatMessages({
    required String conversationId,
    required String userId,
  }) async {
    var userData = await chatMessagesRemoteDataSource.getChatMessages(
      conversationId: conversationId,
      userId: userId,
    );
    return userData;
  }
}
// ----------- Send message repo impl

class SendMessageRepoImpl extends SendMessageRepo {
  final SendMessageRemoteDataSource sendMessageRemoteDataSource;

  SendMessageRepoImpl(this.sendMessageRemoteDataSource);

  @override
  Future<SendMessageResponse> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  }) async {
    var userData = await sendMessageRemoteDataSource.sendMessage(
      conversationId: conversationId,
      senderId: senderId,
      message: message,
    );
    return userData;
  }
}
// ----------- create conversation repo impl

class CreateConversationRepoImpl extends CreateConversationRepo {
  final CreateConversationRemoteDataSource createConversationRemoteDataSource;

  CreateConversationRepoImpl(this.createConversationRemoteDataSource);

  @override
  Future<CreateConversationResponse> createConversation({
    required String userId,
    required String providerId,
  }) async {
    var userData = await createConversationRemoteDataSource.createConversation(
      userId: userId,
      providerId: providerId,
    );
    return userData;
  }
}
