import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/errors/failures.dart';
import '../../../data/repositories/profile_repository_impl.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository profileRepository;

  ProfileBloc({required this.profileRepository}) : super(ProfileInitial()) {
    on<ProfileLoadRequested>(_onProfileLoadRequested);
    on<ProfileCreateRequested>(_onProfileCreateRequested);
    on<ProfileUpdateRequested>(_onProfileUpdateRequested);
    on<ProfileDeleteRequested>(_onProfileDeleteRequested);
    on<ProfileSwitchRequested>(_onProfileSwitchRequested);
    on<ProfileStatisticsRequested>(_onProfileStatisticsRequested);
  }

  Future<void> _onProfileLoadRequested(
    ProfileLoadRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final result = await profileRepository.getProfiles();
    final currentProfile = await profileRepository.getCurrentProfile();

    result.fold(
      (failure) => emit(ProfileError(message: failure.message)),
      (profiles) => emit(ProfileLoaded(
        profiles: profiles,
        currentProfile: currentProfile,
      )),
    );
  }

  Future<void> _onProfileCreateRequested(
    ProfileCreateRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final data = {
      'name': event.name,
      'maturity_rating': event.maturityRating,
      'is_kids': event.isKids,
      if (event.avatarUrl != null) 'avatar_url': event.avatarUrl,
      if (event.pin != null) 'pin': event.pin,
    };

    final result = await profileRepository.createProfile(data);
    result.fold(
      (failure) {
        if (failure is ValidationFailure) {
          emit(ProfileError(
            message: failure.message,
            validationErrors: failure.errors,
          ));
        } else {
          emit(ProfileError(message: failure.message));
        }
      },
      (profile) => emit(ProfileCreated(profile: profile)),
    );
  }

  Future<void> _onProfileUpdateRequested(
    ProfileUpdateRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final result = await profileRepository.updateProfile(event.uuid, event.data);
    result.fold(
      (failure) {
        if (failure is ValidationFailure) {
          emit(ProfileError(
            message: failure.message,
            validationErrors: failure.errors,
          ));
        } else {
          emit(ProfileError(message: failure.message));
        }
      },
      (profile) => emit(ProfileUpdated(profile: profile)),
    );
  }

  Future<void> _onProfileDeleteRequested(
    ProfileDeleteRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final result = await profileRepository.deleteProfile(event.uuid);
    result.fold(
      (failure) => emit(ProfileError(message: failure.message)),
      (_) => emit(ProfileDeleted()),
    );
  }

  Future<void> _onProfileSwitchRequested(
    ProfileSwitchRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final result = await profileRepository.switchProfile(event.uuid, event.pin);
    result.fold(
      (failure) => emit(ProfileError(message: failure.message)),
      (profile) => emit(ProfileSwitched(profile: profile)),
    );
  }

  Future<void> _onProfileStatisticsRequested(
    ProfileStatisticsRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final result = await profileRepository.getProfileStatistics(event.uuid);
    result.fold(
      (failure) => emit(ProfileError(message: failure.message)),
      (statistics) => emit(ProfileStatisticsLoaded(statistics: statistics)),
    );
  }
}
