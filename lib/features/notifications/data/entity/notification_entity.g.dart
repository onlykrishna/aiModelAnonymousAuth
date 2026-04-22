// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationEntity _$NotificationEntityFromJson(Map<String, dynamic> json) =>
    NotificationEntity(
      id: json['id'] as String?,
      title: json['title'] as String?,
      body: json['body'] as String?,
      modelId: json['modelId'] as String?,
      receivedAt: (json['receivedAt'] as num?)?.toInt(),
      isRead: json['isRead'] as bool?,
    );

Map<String, dynamic> _$NotificationEntityToJson(NotificationEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'modelId': instance.modelId,
      'receivedAt': instance.receivedAt,
      'isRead': instance.isRead,
    };
