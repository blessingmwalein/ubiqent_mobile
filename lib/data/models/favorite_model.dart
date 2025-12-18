import 'package:json_annotation/json_annotation.dart';
import 'content_model.dart';

part 'favorite_model.g.dart';

@JsonSerializable(explicitToJson: true)
class FavoriteModel {
  final int id;
  @JsonKey(name: 'profile_id')
  final int profileId;
  @JsonKey(name: 'content_item_id')
  final int contentItemId;
  @JsonKey(name: 'content_item')
  final ContentModel contentItem;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  FavoriteModel({
    required this.id,
    required this.profileId,
    required this.contentItemId,
    required this.contentItem,
    required this.createdAt,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) =>
      _$FavoriteModelFromJson(json);
  Map<String, dynamic> toJson() => _$FavoriteModelToJson(this);
}
