import 'package:equatable/equatable.dart';
import '../../../data/models/profile_model.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final List<ProfileModel> profiles;
  final ProfileModel? currentProfile;

  const ProfileLoaded({
    required this.profiles,
    this.currentProfile,
  });

  @override
  List<Object?> get props => [profiles, currentProfile];
}

class ProfileSwitched extends ProfileState {
  final ProfileModel profile;

  const ProfileSwitched({required this.profile});

  @override
  List<Object?> get props => [profile];
}

class ProfileCreated extends ProfileState {
  final ProfileModel profile;

  const ProfileCreated({required this.profile});

  @override
  List<Object?> get props => [profile];
}

class ProfileUpdated extends ProfileState {
  final ProfileModel profile;

  const ProfileUpdated({required this.profile});

  @override
  List<Object?> get props => [profile];
}

class ProfileDeleted extends ProfileState {}

class ProfileStatisticsLoaded extends ProfileState {
  final Map<String, dynamic> statistics;

  const ProfileStatisticsLoaded({required this.statistics});

  @override
  List<Object?> get props => [statistics];
}

class ProfileError extends ProfileState {
  final String message;
  final Map<String, List<String>>? validationErrors;

  const ProfileError({
    required this.message,
    this.validationErrors,
  });

  @override
  List<Object?> get props => [message, validationErrors];
}
