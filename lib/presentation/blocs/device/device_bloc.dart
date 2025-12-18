import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/device_repository_impl.dart';
import 'device_event.dart';
import 'device_state.dart';

class DeviceBloc extends Bloc<DeviceEvent, DeviceState> {
  final DeviceRepository deviceRepository;

  DeviceBloc({required this.deviceRepository}) : super(DeviceInitial()) {
    on<DeviceLoadRequested>(_onDeviceLoadRequested);
    on<DeviceRegisterRequested>(_onDeviceRegisterRequested);
    on<DeviceRemoveRequested>(_onDeviceRemoveRequested);
  }

  Future<void> _onDeviceLoadRequested(
    DeviceLoadRequested event,
    Emitter<DeviceState> emit,
  ) async {
    emit(DeviceLoading());

    final result = await deviceRepository.getDevices();
    result.fold(
      (failure) => emit(DeviceError(message: failure.message)),
      (devices) => emit(DeviceLoaded(devices: devices)),
    );
  }

  Future<void> _onDeviceRegisterRequested(
    DeviceRegisterRequested event,
    Emitter<DeviceState> emit,
  ) async {
    final result = await deviceRepository.registerDevice(event.deviceData);
    result.fold(
      (failure) => emit(DeviceError(message: failure.message)),
      (device) {
        emit(DeviceRegistered(device: device));
        // Reload devices after registration
        add(DeviceLoadRequested());
      },
    );
  }

  Future<void> _onDeviceRemoveRequested(
    DeviceRemoveRequested event,
    Emitter<DeviceState> emit,
  ) async {
    final result = await deviceRepository.removeDevice(event.uuid);
    result.fold(
      (failure) => emit(DeviceError(message: failure.message)),
      (_) {
        emit(DeviceRemoved());
        // Reload devices after removal
        add(DeviceLoadRequested());
      },
    );
  }
}
