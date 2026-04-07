import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/utils/functions/setup_service_locator.dart';
import '../../../../core/utils/network/api/network_api.dart';
import '../../../../core/utils/network/network_request.dart';
import '../../../../core/utils/network/network_utils.dart';
import '../../../chat/data/models/conversations_model/conversations_model.dart';
import '../models/chat_messages_model/chat_messages_model.dart';
import '../models/create_conversation_model/create_conversation_model.dart';
import '../models/send_message_model/send_message_model.dart';

typedef ConversationsResponse = Either<String, ConversationsModel>;

abstract class ConversationsRemoteDataSource {
  Future<ConversationsResponse> getConversations(final String userId);
}

class ConversationsRemoteDataSourceImpl extends ConversationsRemoteDataSource {
  @override
  Future<ConversationsResponse> getConversations(final String userId) async {
    ConversationsResponse conversationsResponse = left("");

    await getIt<NetworkRequest>().requestFutureData<ConversationsModel>(
      Method.get,

      options: Options(
        contentType: Headers.jsonContentType,
        headers: {},
      ), // JSON
      //   params: body,
      queryParams: {"UserId": userId},
      newBaseUrl: Api.mainAppUrl,
      url: Api.getConversationsApiCall,
      onSuccess: (data) {
        if (data.statusCode == 200) {
          conversationsResponse = right(data);
        } else {
          conversationsResponse = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        conversationsResponse = left(code.toString());
      },
    );

    return conversationsResponse;
  }
}
//**************************************************//
// -------------------- Chat Messages --------------------

typedef ChatMessagesResponse = Either<String, ChatMessagesModel>;

abstract class ChatMessagesRemoteDataSource {
  Future<ChatMessagesResponse> getChatMessages({
    required String conversationId,
    required String userId,
  });
}

class ChatMessagesRemoteDataSourceImpl extends ChatMessagesRemoteDataSource {
  @override
  Future<ChatMessagesResponse> getChatMessages({
    required String conversationId,
    required String userId,
  }) async {
    ChatMessagesResponse chatMessagesResponse = left("");

    await getIt<NetworkRequest>().requestFutureData<ChatMessagesModel>(
      Method.get,
      options: Options(
        contentType: Headers.jsonContentType,
        headers: {},
      ), // JSON
      //   params: body,
      queryParams: {"UserId": userId, "ConversationId": conversationId},
      newBaseUrl: Api.mainAppUrl,
      url: Api.getChatMessagesApiCall,
      onSuccess: (data) {
        if (data.statusCode == 200) {
          chatMessagesResponse = right(data);
        } else {
          chatMessagesResponse = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        chatMessagesResponse = left("$msg  $code");
      },
    );

    return chatMessagesResponse;
  }
}

// -------- Send message -------- //

typedef SendMessageResponse = Either<String, SendMessageModel>;

abstract class SendMessageRemoteDataSource {
  Future<SendMessageResponse> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  });
}

class SendMessageRemoteDataSourceImpl extends SendMessageRemoteDataSource {
  @override
  Future<SendMessageResponse> sendMessage({
    required String conversationId,
    required String senderId,
    required String message,
  }) async {
    SendMessageResponse sendMessageResponse = left("");

    await getIt<NetworkRequest>().requestFutureData<SendMessageModel>(
      Method.post,
      options: Options(contentType: Headers.jsonContentType, headers: {}),
      params: {
        "conversationId": conversationId,
        "senderId": senderId,
        "content": message,
      },
      newBaseUrl: Api.mainAppUrl,
      url: Api.sendMessageApiCall,
      onSuccess: (data) {
        if (data.statusCode == 200) {
          sendMessageResponse = right(data);
        } else {
          sendMessageResponse = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        sendMessageResponse = left("$msg  $code");
      },
    );

    return sendMessageResponse;
  }
}
// --------Create conversation -------- //

typedef CreateConversationResponse = Either<String, CreateConversationModel>;

abstract class CreateConversationRemoteDataSource {
  Future<CreateConversationResponse> createConversation({
    required String userId,
    required String providerId,
  });
}

class CreateConversationRemoteDataSourceImpl
    extends CreateConversationRemoteDataSource {
  @override
  Future<CreateConversationResponse> createConversation({
    required String userId,
    required String providerId,
  }) async {
    CreateConversationResponse createConversationResponse = left("");

    await getIt<NetworkRequest>().requestFutureData<CreateConversationModel>(
      Method.post,
      options: Options(contentType: Headers.jsonContentType, headers: {}),
      params: {"user1Id": userId, "user2Id": providerId},
      newBaseUrl: Api.mainAppUrl,
      url: Api.createConversationApiCall,
      onSuccess: (data) {
        if (data.statusCode == 200) {
          createConversationResponse = right(data);
        } else {
          createConversationResponse = left(data.message ?? 'Unknown error');
        }
      },
      onError: (code, msg) {
        createConversationResponse = left("$msg  $code");
      },
    );

    return createConversationResponse;
  }
}
