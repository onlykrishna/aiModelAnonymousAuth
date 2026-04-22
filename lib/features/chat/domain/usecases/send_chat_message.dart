import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';
import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/chat/domain/model/chat_message_model.dart';
import 'package:ai_explorer/features/chat/domain/repository/chat_repository.dart';

class SendChatMessageParams {
  final String userMessage;
  final AiModelModel aboutModel;
  final List<ChatMessageModel> history;

  const SendChatMessageParams({
    required this.userMessage,
    required this.aboutModel,
    required this.history,
  });
}

class SendChatMessage implements UseCase<ChatMessageModel, SendChatMessageParams> {
  final ChatRepository _repository;

  const SendChatMessage(this._repository);

  @override
  ResultFuture<ChatMessageModel> call(SendChatMessageParams params) async {
    return _repository.sendMessage(
      userMessage: params.userMessage,
      aboutModel: params.aboutModel,
      history: params.history,
    );
  }
}
