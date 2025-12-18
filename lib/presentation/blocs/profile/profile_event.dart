import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class ProfileLoadRequested extends ProfileEvent {}

class ProfileCreateRequested extends ProfileEvent {
  final String name;
  final String? avatarUrl;
  final String maturityRating;
  final bool isKids;
  final String? pin;

  const ProfileCreateRequested({
    required this.name,
    this.avatarUrl,
    required this.maturityRating,
    required this.isKids,
    this.pin,
  });

  @override
  List<Object?> get props => [name, avatarUrl, maturityRating, isKids, pin];
}

class ProfileUpdateRequested extends ProfileEvent {
  final String uuid;
  final Map<String, dynamic> data;

  const ProfileUpdateRequested({
    required this.uuid,
    required this.data,
  });

  @override
  List<Object?> get props => [uuid, data];
}

class ProfileDeleteRequested extends ProfileEvent {
  final String uuid;

  const ProfileDeleteRequested({required this.uuid});

  @override
  List<Object?> get props => [uuid];
}

class ProfileSwitchRequested extends ProfileEvent {
  final String uuid;
  final String? pin;

  const ProfileSwitchRequested({
    required this.uuid,
    this.pin,
  });

  @override
  List<Object?> get props => [uuid, pin];
}

class ProfileStatisticsRequested extends ProfileEvent {
  final String uuid;

  const ProfileStatisticsRequested({required this.uuid});

  @override
  List<Object?> get props => [uuid];
}
