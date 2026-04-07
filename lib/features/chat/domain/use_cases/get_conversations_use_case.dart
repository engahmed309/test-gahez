import '../../data/data_source/chat_remote_data_source.dart';
import '../../data/models/conversations_model/conversations_model.dart';
import '../repos/chats_repos.dart';

abstract class UseCase<type> {
  Future<ConversationsResponse> call(final String userId);
}

class ConversationsUseCase extends UseCase<ConversationsModel> {
  final ConversationsRepo conversationsRepo;
  ConversationsUseCase(this.conversationsRepo);

  @override
  Future<ConversationsResponse> call(final String userId) async {
    return await conversationsRepo.getConversations(userId);
  }
}
