import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/interest_repository_impl.dart';
import 'interests_event.dart';
import 'interests_state.dart';

class InterestsBloc extends Bloc<InterestsEvent, InterestsState> {
  final InterestRepository interestRepository;

  InterestsBloc({required this.interestRepository}) : super(InterestsInitial()) {
    on<InterestsLoadRequested>(_onInterestsLoadRequested);
  }

  Future<void> _onInterestsLoadRequested(
    InterestsLoadRequested event,
    Emitter<InterestsState> emit,
  ) async {
    emit(InterestsLoading());

    final result = await interestRepository.getInterests();
    result.fold(
      (failure) => emit(InterestsError(message: failure.message)),
      (interests) => emit(InterestsLoaded(interests: interests)),
    );
  }
}
