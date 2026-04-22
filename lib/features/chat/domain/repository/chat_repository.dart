import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/chat/domain/model/chat_message_model.dart';

abstract interface class ChatRepository {
  ResultFuture<ChatMessageModel> sendMessage({
    required String userMessage,
    required AiModelModel aboutModel,
    required List<ChatMessageModel> history,
  });
}
