part of 'network_bloc.dart';

@immutable
sealed class NetworkEvent {}

final class NetworkObserveEvent extends NetworkEvent {}

final class _NetworkChangedEvent extends NetworkEvent {
  final bool hasConnection;
  _NetworkChangedEvent(this.hasConnection);
}

