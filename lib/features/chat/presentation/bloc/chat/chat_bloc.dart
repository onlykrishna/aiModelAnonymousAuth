import 'dart:async';
import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/chat/domain/model/chat_message_model.dart';
import 'package:ai_explorer/features/chat/domain/model/chat_session_model.dart';
import 'package:ai_explorer/features/chat/domain/usecases/send_chat_message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final SendChatMessage _sendChatMessage;
  AiModelModel? _currentModel;

  ChatBloc({
    required SendChatMessage sendChatMessage,
  })  : _sendChatMessage = sendChatMessage,
        super(const ChatInitial()) {
    on<InitChatSessionEvent>(_onInitSession);
    on<SendMessageEvent>(_onSendMessage);
    on<ClearChatEvent>(_onClearChat);
  }

  Future<void> _onInitSession(
    InitChatSessionEvent event,
    Emitter<ChatState> emit,
  ) async {
    _currentModel = event.model;
    emit(ChatSessionActiveState(ChatSessionModel(
      modelId: event.model.id,
      modelName: event.model.name,
      messages: const [],
    )));
  }

  Future<void> _onSendMessage(
    SendMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    if (_currentModel == null) return;
    ChatSessionModel? currentSession;
    if (state is ChatSessionActiveState) {
      currentSession = (state as ChatSessionActiveState).session;
    } else if (state is ChatTypingState) {
      currentSession = (state as ChatTypingState).session;
    } else if (state is ChatErrorState) {
      currentSession = (state as ChatErrorState).session;
    }

    if (currentSession == null) return;

    // 1. Add User Message
    final userMsg = ChatMessageModel(
      id: const Uuid().v4(),
      content: event.content,
      role: ChatRole.user,
      timestamp: DateTime.now().millisecondsSinceEpoch,
    );

    final updatedMessages = [...currentSession.messages, userMsg];
    final updatedSession = currentSession.copyWith(
      messages: updatedMessages,
      isTyping: true,
    );
    emit(ChatTypingState(updatedSession));

    // 2. Clear typing status if sending fails
    final result = await _sendChatMessage(SendChatMessageParams(
      userMessage: event.content,
      aboutModel: _currentModel!,
      history: updatedMessages,
    ));

    result.fold(
      (failure) => emit(ChatErrorState(
        failure.message,
        updatedSession.copyWith(isTyping: false),
      )),
      (assistantMsg) => emit(ChatSessionActiveState(
        updatedSession.copyWith(
          messages: [...updatedMessages, assistantMsg],
          isTyping: false,
        ),
      )),
    );
  }

  Future<void> _onClearChat(
    ClearChatEvent event,
    Emitter<ChatState> emit,
  ) async {
    if (_currentModel != null) {
      emit(ChatSessionActiveState(ChatSessionModel(
        modelId: _currentModel!.id,
        modelName: _currentModel!.name,
        messages: const [],
      )));
    } else {
      emit(const ChatInitial());
    }
  }
}
