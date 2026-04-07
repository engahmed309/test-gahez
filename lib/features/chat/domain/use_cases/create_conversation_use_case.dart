import '../../data/data_source/chat_remote_data_source.dart';
import '../../data/models/create_conversation_model/create_conversation_model.dart';
import '../repos/chats_repos.dart';

abstract class UseCase<type> {
  Future<CreateConversationResponse> call({
    required String userId,
    required String providerId,
  });
}

class CreateConversationUseCase extends UseCase<CreateConversationModel> {
  final CreateConversationRepo createConversationRepo;
  CreateConversationUseCase(this.createConversationRepo);

  @override
  Future<CreateConversationResponse> call({
    required String userId,
    required String providerId,
  }) async {
    return await createConversationRepo.createConversation(
      userId: userId,
      providerId: providerId,
    );
  }
}
