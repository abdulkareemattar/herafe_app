import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/craft_entity.dart';

part 'craft_model.freezed.dart';
part 'craft_model.g.dart';

@freezed
abstract class CraftModel with _$CraftModel {
  const CraftModel._();

  const factory CraftModel({
    required String id, 
    required String name,
    String? description,
    @JsonKey(name: 'icon_url') String? iconUrl,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _CraftModel;

  factory CraftModel.fromJson(Map<String, dynamic> json) =>
      _$CraftModelFromJson(json);

  CraftEntity toEntity() {
    return CraftEntity(
      id: id, 
      name: name,
      description: description,
      iconUrl: iconUrl,
      createdAt: createdAt,
    );
  }
}
