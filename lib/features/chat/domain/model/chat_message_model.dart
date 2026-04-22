import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_message_model.freezed.dart';

enum ChatRole { user, assistant, system }

@freezed
abstract class ChatMessageModel with _$ChatMessageModel {
  const factory ChatMessageModel({
    required String id,
    required String content,
    required ChatRole role,
    required int timestamp,
    @Default(false) bool isLoading,
  }) = _ChatMessageModel;
}
