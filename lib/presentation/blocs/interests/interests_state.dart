import 'package:equatable/equatable.dart';
import '../../../data/models/interest_model.dart';

abstract class InterestsState extends Equatable {
  const InterestsState();

  @override
  List<Object?> get props => [];
}

class InterestsInitial extends InterestsState {}

class InterestsLoading extends InterestsState {}

class InterestsLoaded extends InterestsState {
  final Map<String, List<InterestModel>> interests;

  const InterestsLoaded({required this.interests});

  @override
  List<Object?> get props => [interests];
}

class InterestsError extends InterestsState {
  final String message;

  const InterestsError({required this.message});

  @override
  List<Object?> get props => [message];
}
