part of 'create_conversation_cubit.dart';

@immutable
sealed class CreateConversationState {
  const CreateConversationState();
  List<Object> get props => [];
}

final class CreateConversationInitial extends CreateConversationState {}

class CreateConversationLoading extends CreateConversationState {
  const CreateConversationLoading();
}

class CreateConversationSuccessful extends CreateConversationState {
  final CreateConversationModel response;

  const CreateConversationSuccessful(this.response);
}

class CreateConversationFailed extends CreateConversationState {
  final String message;
  const CreateConversationFailed(this.message);
}
