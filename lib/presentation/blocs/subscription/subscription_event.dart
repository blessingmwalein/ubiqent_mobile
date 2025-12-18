import 'package:equatable/equatable.dart';

abstract class SubscriptionEvent extends Equatable {
  const SubscriptionEvent();

  @override
  List<Object?> get props => [];
}

class SubscriptionLoadRequested extends SubscriptionEvent {}

class PackagesLoadRequested extends SubscriptionEvent {}

class SubscriptionCancelRequested extends SubscriptionEvent {}

class SubscriptionRenewRequested extends SubscriptionEvent {}
