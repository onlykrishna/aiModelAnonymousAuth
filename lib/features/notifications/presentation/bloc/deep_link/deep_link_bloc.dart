import 'dart:async';
import 'package:ai_explorer/core/utils/deep_link_parser.dart';
import 'package:app_links/app_links.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class DeepLinkEvent extends Equatable {
  const DeepLinkEvent();
  @override
  List<Object?> get props => [];
}

class InitDeepLinksEvent extends DeepLinkEvent {}

class _HandleLinkEvent extends DeepLinkEvent {
  final Uri uri;
  const _HandleLinkEvent(this.uri);
  @override
  List<Object?> get props => [uri];
}

sealed class DeepLinkState extends Equatable {
  const DeepLinkState();
  @override
  List<Object?> get props => [];
}

class DeepLinkInitial extends DeepLinkState {}

class NavigateToModelDetailState extends DeepLinkState {
  final String modelId;
  const NavigateToModelDetailState(this.modelId);
  @override
  List<Object?> get props => [modelId];
}

class DeepLinkBloc extends Bloc<DeepLinkEvent, DeepLinkState> {
  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  DeepLinkBloc() : super(DeepLinkInitial()) {
    on<InitDeepLinksEvent>(_onInit);
    on<_HandleLinkEvent>(_onHandleLink);
  }

  Future<void> _onInit(InitDeepLinksEvent event, Emitter<DeepLinkState> emit) async {
    // 1. Handle initial link
    try {
      final initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        add(_HandleLinkEvent(initialUri));
      }
    } catch (_) {}

    // 2. Listen to incoming links
    _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
      add(_HandleLinkEvent(uri));
    });
  }

  void _onHandleLink(_HandleLinkEvent event, Emitter<DeepLinkState> emit) {
    final modelId = DeepLinkParser.getModelId(event.uri);
    if (modelId != null) {
      emit(NavigateToModelDetailState(modelId));
      // Re-emit initial to allow repeated triggers
      emit(DeepLinkInitial());
    }
  }

  @override
  Future<void> close() {
    _linkSubscription?.cancel();
    return super.close();
  }
}
