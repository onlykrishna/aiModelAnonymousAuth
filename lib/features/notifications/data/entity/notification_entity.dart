import 'package:ai_explorer/features/notifications/domain/model/notification_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_entity.g.dart';

@JsonSerializable()
class NotificationEntity {
  final String? id;
  final String? title;
  final String? body;
  final String? modelId;
  final int? receivedAt;
  final bool? isRead;

  NotificationEntity({
    this.id,
    this.title,
    this.body,
    this.modelId,
    this.receivedAt,
    this.isRead,
  });

  factory NotificationEntity.fromJson(Map<String, dynamic> json) =>
      _$NotificationEntityFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationEntityToJson(this);

  NotificationModel toModel() {
    return NotificationModel(
      id: id ?? '',
      title: title ?? '',
      body: body ?? '',
      modelId: modelId,
      receivedAt: receivedAt ?? DateTime.now().millisecondsSinceEpoch,
      isRead: isRead ?? false,
    );
  }

  factory NotificationEntity.fromModel(NotificationModel model) {
    return NotificationEntity(
      id: model.id,
      title: model.title,
      body: model.body,
      modelId: model.modelId,
      receivedAt: model.receivedAt,
      isRead: model.isRead,
    );
  }
}
