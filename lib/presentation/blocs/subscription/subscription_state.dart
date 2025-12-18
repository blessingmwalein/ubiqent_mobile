import 'package:equatable/equatable.dart';
import '../../../data/models/package_model.dart';
import '../../../data/models/subscription_model.dart';

abstract class SubscriptionState extends Equatable {
  const SubscriptionState();

  @override
  List<Object?> get props => [];
}

class SubscriptionInitial extends SubscriptionState {}

class SubscriptionLoading extends SubscriptionState {}

class SubscriptionLoaded extends SubscriptionState {
  final SubscriptionModel? subscription;

  const SubscriptionLoaded({this.subscription});

  @override
  List<Object?> get props => [subscription];
}

class PackagesLoaded extends SubscriptionState {
  final List<PackageModel> packages;

  const PackagesLoaded({required this.packages});

  @override
  List<Object?> get props => [packages];
}

class SubscriptionCancelled extends SubscriptionState {
  final SubscriptionModel subscription;

  const SubscriptionCancelled({required this.subscription});

  @override
  List<Object?> get props => [subscription];
}

class SubscriptionRenewed extends SubscriptionState {
  final SubscriptionModel subscription;

  const SubscriptionRenewed({required this.subscription});

  @override
  List<Object?> get props => [subscription];
}

class SubscriptionError extends SubscriptionState {
  final String message;

  const SubscriptionError({required this.message});

  @override
  List<Object?> get props => [message];
}
