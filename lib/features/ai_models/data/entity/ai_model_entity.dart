import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ai_model_entity.g.dart';

// TypeId 0 is reserved for AiModelEntity
@JsonSerializable()
class AiModelEntity {
  final String id;
  final String name;
  final String company;
  final String category;
  final String tagline;
  final String description;
  final String logoUrl;
  final String accentColorHex;
  final List<String> pros;
  final List<String> cons;
  final List<String> useCases;
  final String howItWorks;
  final String implementationGuide;
  final String apiEndpoint;
  final String pricing;
  final String releaseDate;
  final bool isPopular;
  @JsonKey(defaultValue: '')
  final String playgroundUrl;
  @JsonKey(defaultValue: '')
  final String documentationUrl;

  const AiModelEntity({
    required this.id,
    required this.name,
    required this.company,
    required this.category,
    required this.tagline,
    required this.description,
    required this.logoUrl,
    required this.accentColorHex,
    required this.pros,
    required this.cons,
    required this.useCases,
    required this.howItWorks,
    required this.implementationGuide,
    required this.apiEndpoint,
    required this.pricing,
    required this.releaseDate,
    required this.isPopular,
    required this.playgroundUrl,
    required this.documentationUrl,
  });

  factory AiModelEntity.fromJson(Map<String, dynamic> json) =>
      _$AiModelEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AiModelEntityToJson(this);
}

/// Manual Hive TypeAdapter — replaces hive_generator which is incompatible
/// with bloc_test on Dart 3.x due to analyzer version conflicts.
class AiModelEntityAdapter extends TypeAdapter<AiModelEntity> {
  @override
  final int typeId = 0;

  @override
  AiModelEntity read(BinaryReader reader) {
    final numFields = reader.readByte();
    final fields = <int, dynamic>{
      for (var i = 0; i < numFields; i++) reader.readByte(): reader.read(),
    };
    return AiModelEntity(
      id: (fields[0] as String?) ?? '',
      name: (fields[1] as String?) ?? 'Unknown Model',
      company: (fields[2] as String?) ?? 'Unknown Company',
      category: (fields[3] as String?) ?? 'General',
      tagline: (fields[4] as String?) ?? '',
      description: (fields[5] as String?) ?? '',
      logoUrl: (fields[6] as String?) ?? '',
      accentColorHex: (fields[7] as String?) ?? '#00D4FF',
      pros: (fields[8] as List?)?.cast<String>() ?? [],
      cons: (fields[9] as List?)?.cast<String>() ?? [],
      useCases: (fields[10] as List?)?.cast<String>() ?? [],
      howItWorks: (fields[11] as String?) ?? '',
      implementationGuide: (fields[12] as String?) ?? '',
      apiEndpoint: (fields[13] as String?) ?? '',
      pricing: (fields[14] as String?) ?? '',
      releaseDate: (fields[15] as String?) ?? '',
      isPopular: (fields[16] as bool?) ?? false,
      playgroundUrl: (fields[17] as String?) ?? '',
      documentationUrl: (fields[18] as String?) ?? '',
    );
  }

  @override
  void write(BinaryWriter writer, AiModelEntity obj) {
    writer
      ..writeByte(19)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.company)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.tagline)
      ..writeByte(5)
      ..write(obj.description)
      ..writeByte(6)
      ..write(obj.logoUrl)
      ..writeByte(7)
      ..write(obj.accentColorHex)
      ..writeByte(8)
      ..write(obj.pros)
      ..writeByte(9)
      ..write(obj.cons)
      ..writeByte(10)
      ..write(obj.useCases)
      ..writeByte(11)
      ..write(obj.howItWorks)
      ..writeByte(12)
      ..write(obj.implementationGuide)
      ..writeByte(13)
      ..write(obj.apiEndpoint)
      ..writeByte(14)
      ..write(obj.pricing)
      ..writeByte(15)
      ..write(obj.releaseDate)
      ..writeByte(16)
      ..write(obj.isPopular)
      ..writeByte(17)
      ..write(obj.playgroundUrl)
      ..writeByte(18)
      ..write(obj.documentationUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AiModelEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
