import 'package:ai_explorer/features/chat/domain/model/chat_message_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_session_model.freezed.dart';

@freezed
abstract class ChatSessionModel with _$ChatSessionModel {
  const factory ChatSessionModel({
    required String modelId,
    required String modelName,
    required List<ChatMessageModel> messages,
    @Default(false) bool isTyping,
  }) = _ChatSessionModel;
}
