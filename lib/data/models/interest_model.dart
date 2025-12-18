import 'package:json_annotation/json_annotation.dart';

part 'interest_model.g.dart';

@JsonSerializable()
class InterestModel {
  final int id;
  final String name;
  final String? slug;
  final String? icon;
  final String? description;

  InterestModel({
    required this.id,
    required this.name,
    this.slug,
    this.icon,
    this.description,
  });

  factory InterestModel.fromJson(Map<String, dynamic> json) => _$InterestModelFromJson(json);
  Map<String, dynamic> toJson() => _$InterestModelToJson(this);
}
