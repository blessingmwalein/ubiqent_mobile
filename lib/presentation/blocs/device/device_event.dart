import 'package:equatable/equatable.dart';

abstract class DeviceEvent extends Equatable {
  const DeviceEvent();

  @override
  List<Object?> get props => [];
}

class DeviceLoadRequested extends DeviceEvent {}

class DeviceRegisterRequested extends DeviceEvent {
  final Map<String, dynamic> deviceData;

  const DeviceRegisterRequested({required this.deviceData});

  @override
  List<Object?> get props => [deviceData];
}

class DeviceRemoveRequested extends DeviceEvent {
  final String uuid;

  const DeviceRemoveRequested({required this.uuid});

  @override
  List<Object?> get props => [uuid];
}
