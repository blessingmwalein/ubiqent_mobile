import 'package:json_annotation/json_annotation.dart';
import 'interest_model.dart';

part 'profile_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ProfileModel {
  final int? id;
  final String uuid;
  @JsonKey(name: 'account_id', fromJson: _accountIdFromJson)
  final String accountId;
  final String name;
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;
  @JsonKey(name: 'maturity_rating')
  final String? maturityRating;
  @JsonKey(name: 'is_primary')
  final bool? isPrimary;
  @JsonKey(name: 'is_kids')
  final bool? isKids;
  @JsonKey(name: 'pin_enabled')
  final bool? pinEnabled;
  final List<InterestModel>? interests;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  ProfileModel({
    this.id,
    required this.uuid,
    required this.accountId,
    required this.name,
    this.avatarUrl,
    this.maturityRating,
    this.isPrimary,
    this.isKids,
    this.pinEnabled,
    this.interests,
    this.createdAt,
    this.updatedAt,
  });

  static String _accountIdFromJson(dynamic accountId) {
    if (accountId is int) return accountId.toString();
    if (accountId is String) return accountId;
    return '';
  }

  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileModelToJson(this);

  ProfileModel copyWith({
    int? id,
    String? uuid,
    String? accountId,
    String? name,
    String? avatarUrl,
    String? maturityRating,
    bool? isPrimary,
    bool? isKids,
    bool? pinEnabled,
    List<InterestModel>? interests,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      accountId: accountId ?? this.accountId,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      maturityRating: maturityRating ?? this.maturityRating,
      isPrimary: isPrimary ?? this.isPrimary,
      isKids: isKids ?? this.isKids,
      pinEnabled: pinEnabled ?? this.pinEnabled,
      interests: interests ?? this.interests,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
