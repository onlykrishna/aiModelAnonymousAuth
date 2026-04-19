import 'package:ai_explorer/core/network_manager/network_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../locator.dart';

part 'network_event.dart';
part 'network_state.dart';

class NetworkBloc extends Bloc<NetworkEvent, NetworkState> {
  final NetworkService _networkService = locator.get<NetworkService>();

  NetworkBloc() : super(NetworkInitial()) {
    on<NetworkObserveEvent>(_observe);
    on<_NetworkChangedEvent>(_changed);
  }

  Future<void> _observe(
    NetworkObserveEvent event,
    Emitter<NetworkState> emit,
  ) async {
    final initial = await _networkService.doWeHaveNetwork();
    emit(initial ? NetworkConnectedState() : NetworkDisconnectedState());

    _networkService.observeNetwork((hasConnection) {
      add(_NetworkChangedEvent(hasConnection));
    });
  }

  void _changed(_NetworkChangedEvent event, Emitter<NetworkState> emit) {
    emit(event.hasConnection ? NetworkConnectedState() : NetworkDisconnectedState());
  }
}

