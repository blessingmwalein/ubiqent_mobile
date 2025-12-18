import 'package:json_annotation/json_annotation.dart';

part 'category_model.g.dart';

@JsonSerializable()
class CategoryModel {
  final int id;
  final String name;
  final String? slug;
  final String? description;
  final String? icon;
  @JsonKey(name: 'is_active')
  final bool isActive;

  CategoryModel({
    required this.id,
    required this.name,
    this.slug,
    this.description,
    this.icon,
    required this.isActive,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => _$CategoryModelFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}
