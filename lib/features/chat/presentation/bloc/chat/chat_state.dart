import 'package:ai_explorer/features/chat/domain/model/chat_session_model.dart';
import 'package:equatable/equatable.dart';

sealed class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object?> get props => [];
}

class ChatInitial extends ChatState {
  const ChatInitial();
}

class ChatSessionActiveState extends ChatState {
  final ChatSessionModel session;
  const ChatSessionActiveState(this.session);

  @override
  List<Object?> get props => [session];
}

class ChatTypingState extends ChatState {
  final ChatSessionModel session;
  const ChatTypingState(this.session);

  @override
  List<Object?> get props => [session];
}

class ChatErrorState extends ChatState {
  final String message;
  final ChatSessionModel session;
  const ChatErrorState(this.message, this.session);

  @override
  List<Object?> get props => [message, session];
}
