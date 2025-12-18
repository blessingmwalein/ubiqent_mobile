import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../models/device_model.dart';

abstract class DeviceRemoteDataSource {
  Future<List<DeviceModel>> getDevices();
  Future<DeviceModel> registerDevice(Map<String, dynamic> deviceData);
  Future<void> removeDevice(String uuid);
}

class DeviceRemoteDataSourceImpl implements DeviceRemoteDataSource {
  final DioClient dioClient;

  DeviceRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<DeviceModel>> getDevices() async {
    try {
      final response = await dioClient.get(ApiConstants.devices);
      
      final data = response.data['data'] as List;
      return data
          .map((item) => DeviceModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(
          message: e.response?.data['message'] ?? 'Unauthorized',
        );
      }
      throw ServerException(
        message: e.response?.data['message'] ?? 'Failed to fetch devices',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  @override
  Future<DeviceModel> registerDevice(Map<String, dynamic> deviceData) async {
    try {
      final response = await dioClient.post(
        ApiConstants.deviceRegister,
        data: deviceData,
      );
      
      return DeviceModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(
          message: e.response?.data['message'] ?? 'Unauthorized',
        );
      }
      throw ServerException(
        message: e.response?.data['message'] ?? 'Failed to register device',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  @override
  Future<void> removeDevice(String uuid) async {
    try {
      await dioClient.delete(ApiConstants.deviceDelete(uuid));
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(
          message: e.response?.data['message'] ?? 'Unauthorized',
        );
      }
      throw ServerException(
        message: e.response?.data['message'] ?? 'Failed to remove device',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }
}
