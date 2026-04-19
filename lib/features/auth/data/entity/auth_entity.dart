import 'package:json_annotation/json_annotation.dart';

import '../../domain/model/auth_model.dart';

part 'auth_entity.g.dart';

@JsonSerializable()
class AuthEntity {
  final String? uid;
  final bool? isAnonymous;

  const AuthEntity({this.uid, this.isAnonymous});

  factory AuthEntity.fromJson(Map<String, dynamic> json) =>
      _$AuthEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AuthEntityToJson(this);

  AuthModel toModel() {
    return AuthModel(
      uid: uid ?? '',
      isAnonymous: isAnonymous ?? true,
    );
  }
}

