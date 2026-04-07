import '../../data/data_source/chat_remote_data_source.dart';

abstract class ConversationsRepo {
  Future<ConversationsResponse> getConversations(final String userId);
}

//----------- chat messages repo
abstract class ChatMessagesRepo {
  Future<ChatMessagesResponse> getChatMessages({
    required String conversationId,
    required String userId,
  });
}

// -----------Send message repo
abstract class SendMessageRepo {
  Future<SendMessageResponse> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  });
}

// -----------Create conversation repo
abstract class CreateConversationRepo {
  Future<CreateConversationResponse> createConversation({
    required String userId,
    required String providerId,
  });
}
