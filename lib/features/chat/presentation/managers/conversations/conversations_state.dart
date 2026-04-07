part of 'conversations_cubit.dart';

@immutable
sealed class ConversationsState {
  const ConversationsState();
  List<Object> get props => [];
}

final class ConversationsInitial extends ConversationsState {}

class ConversationsLoading extends ConversationsState {
  const ConversationsLoading();
}

class ConversationsSuccessful extends ConversationsState {
  final ConversationsModel conversations;

  const ConversationsSuccessful(this.conversations);
}

class ConversationsFailed extends ConversationsState {
  final String message;
  const ConversationsFailed(this.message);
}
