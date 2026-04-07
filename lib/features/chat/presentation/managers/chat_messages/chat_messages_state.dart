part of 'chat_messages_cubit.dart';

@immutable
sealed class ChatMessagesState {
  const ChatMessagesState();
  List<Object> get props => [];
}

final class ChatMessagesInitial extends ChatMessagesState {}

class ChatMessagesLoading extends ChatMessagesState {
  const ChatMessagesLoading();
}

class ChatMessagesSuccessful extends ChatMessagesState {
  final ChatMessagesModel chatMessages;

  const ChatMessagesSuccessful(this.chatMessages);
}

class ChatMessagesFailed extends ChatMessagesState {
  final String message;
  const ChatMessagesFailed(this.message);
}
