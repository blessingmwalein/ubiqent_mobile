import 'package:equatable/equatable.dart';
import '../../../data/models/device_model.dart';

abstract class DeviceState extends Equatable {
  const DeviceState();

  @override
  List<Object?> get props => [];
}

class DeviceInitial extends DeviceState {}

class DeviceLoading extends DeviceState {}

class DeviceLoaded extends DeviceState {
  final List<DeviceModel> devices;

  const DeviceLoaded({required this.devices});

  @override
  List<Object?> get props => [devices];
}

class DeviceRegistered extends DeviceState {
  final DeviceModel device;

  const DeviceRegistered({required this.device});

  @override
  List<Object?> get props => [device];
}

class DeviceRemoved extends DeviceState {}

class DeviceError extends DeviceState {
  final String message;

  const DeviceError({required this.message});

  @override
  List<Object?> get props => [message];
}
