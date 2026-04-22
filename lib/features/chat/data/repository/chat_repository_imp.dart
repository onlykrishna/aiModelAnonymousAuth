import 'package:ai_explorer/core/error_handling/exceptions.dart';
import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/chat/data/data_source/chat_data_source.dart';
import 'package:ai_explorer/features/chat/domain/model/chat_message_model.dart';
import 'package:ai_explorer/features/chat/domain/repository/chat_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';

class ChatRepositoryImp implements ChatRepository {
  final ChatDataSource _dataSource;

  const ChatRepositoryImp(this._dataSource);

  @override
  ResultFuture<ChatMessageModel> sendMessage({
    required String userMessage,
    required AiModelModel aboutModel,
    required List<ChatMessageModel> history,
  }) async {
    try {
      final response = await _dataSource.sendMessage(
        userMessage: userMessage,
        aboutModel: aboutModel,
        history: history,
      );
      final message = ChatMessageModel(
        id: const Uuid().v4(),
        content: response,
        role: ChatRole.assistant,
        timestamp: DateTime.now().millisecondsSinceEpoch,
        isLoading: false,
      );
      return Right(message);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
