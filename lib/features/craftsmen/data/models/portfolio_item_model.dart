import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/portfolio_item_entity.dart';

part 'portfolio_item_model.freezed.dart';
part 'portfolio_item_model.g.dart';

@freezed
abstract class PortfolioItemModel with _$PortfolioItemModel {
  const PortfolioItemModel._();

  const factory PortfolioItemModel({
    required String id,
    @JsonKey(name: 'craftsman_id') required String craftsmanId,
    required String title,
    @JsonKey(name: 'image_url') required String imageUrl,
    String? description,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _PortfolioItemModel;

  factory PortfolioItemModel.fromJson(Map<String, dynamic> json) =>
      _$PortfolioItemModelFromJson(json);

  PortfolioItemEntity toEntity() {
    return PortfolioItemEntity(
      id: id,
      craftsmanId: craftsmanId,
      imageUrl: imageUrl,
      description: description,
      createdAt: createdAt,
    );
  }
}
