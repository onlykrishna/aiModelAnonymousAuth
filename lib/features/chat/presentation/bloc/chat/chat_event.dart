import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:equatable/equatable.dart';

sealed class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

class InitChatSessionEvent extends ChatEvent {
  final AiModelModel model;
  const InitChatSessionEvent(this.model);

  @override
  List<Object?> get props => [model];
}

class SendMessageEvent extends ChatEvent {
  final String content;
  const SendMessageEvent(this.content);

  @override
  List<Object?> get props => [content];
}

class ClearChatEvent extends ChatEvent {
  const ClearChatEvent();
}
