import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/subscription_repository_impl.dart';
import 'subscription_event.dart';
import 'subscription_state.dart';

class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState> {
  final SubscriptionRepository subscriptionRepository;

  SubscriptionBloc({required this.subscriptionRepository}) : super(SubscriptionInitial()) {
    on<SubscriptionLoadRequested>(_onSubscriptionLoadRequested);
    on<PackagesLoadRequested>(_onPackagesLoadRequested);
    on<SubscriptionCancelRequested>(_onSubscriptionCancelRequested);
    on<SubscriptionRenewRequested>(_onSubscriptionRenewRequested);
  }

  Future<void> _onSubscriptionLoadRequested(
    SubscriptionLoadRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(SubscriptionLoading());

    final result = await subscriptionRepository.getSubscription();
    result.fold(
      (failure) => emit(SubscriptionError(message: failure.message)),
      (subscription) => emit(SubscriptionLoaded(subscription: subscription)),
    );
  }

  Future<void> _onPackagesLoadRequested(
    PackagesLoadRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(SubscriptionLoading());

    final result = await subscriptionRepository.getPackages();
    result.fold(
      (failure) => emit(SubscriptionError(message: failure.message)),
      (packages) => emit(PackagesLoaded(packages: packages)),
    );
  }

  Future<void> _onSubscriptionCancelRequested(
    SubscriptionCancelRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    final result = await subscriptionRepository.cancelSubscription();
    result.fold(
      (failure) => emit(SubscriptionError(message: failure.message)),
      (subscription) {
        emit(SubscriptionCancelled(subscription: subscription));
        // Reload subscription after cancellation
        add(SubscriptionLoadRequested());
      },
    );
  }

  Future<void> _onSubscriptionRenewRequested(
    SubscriptionRenewRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    final result = await subscriptionRepository.renewSubscription();
    result.fold(
      (failure) => emit(SubscriptionError(message: failure.message)),
      (subscription) {
        emit(SubscriptionRenewed(subscription: subscription));
        // Reload subscription after renewal
        add(SubscriptionLoadRequested());
      },
    );
  }
}
