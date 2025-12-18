import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../models/playback_token_model.dart';

abstract class PlaybackRemoteDataSource {
  Future<PlaybackTokenModel> requestPlaybackToken(PlaybackTokenRequest request);
  Future<String> getStreamUrl(String token);
  Future<String> getHlsManifest(String token);
  Future<PlaybackHlsResponse> getHlsData(String token);
  Future<bool> validateToken(String token);
  Future<List<String>> getQualityOptions(String contentId);
  Future<void> updateProgress(Map<String, dynamic> data);
  Future<Map<String, dynamic>> getResumePosition(String contentId, String profileId);
  Future<void> reportError(Map<String, dynamic> data);
}

class PlaybackRemoteDataSourceImpl implements PlaybackRemoteDataSource {
  final DioClient dioClient;

  PlaybackRemoteDataSourceImpl(this.dioClient);

  @override
  Future<PlaybackTokenModel> requestPlaybackToken(PlaybackTokenRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConstants.playbackToken,
        data: request.toJson(),
      );
      return PlaybackTokenModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<String> getStreamUrl(String token) async {
    try {
      final response = await dioClient.get(ApiConstants.playbackStream(token));
      return response.data['stream_url'];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<String> getHlsManifest(String token) async {
    try {
      final response = await dioClient.get(ApiConstants.playbackHls(token));
      final hlsResponse = PlaybackHlsResponse.fromJson(response.data);
      // Return the first variant URL (original quality)
      if (hlsResponse.variants.isNotEmpty) {
        return hlsResponse.variants.first.url;
      }
      throw ServerException(message: 'No video variants available');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<PlaybackHlsResponse> getHlsData(String token) async {
    try {
      final response = await dioClient.get(ApiConstants.playbackHls(token));
      return PlaybackHlsResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<bool> validateToken(String token) async {
    try {
      final response = await dioClient.get(ApiConstants.playbackValidate(token));
      return response.data['valid'] ?? false;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<String>> getQualityOptions(String contentId) async {
    try {
      final response = await dioClient.get(ApiConstants.playbackQualities(contentId));
      final List<dynamic> data = response.data['qualities'] ?? [];
      return data.map((e) => e.toString()).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> updateProgress(Map<String, dynamic> data) async {
    try {
      await dioClient.post(
        ApiConstants.playbackProgress,
        data: data,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> getResumePosition(String contentId, String profileId) async {
    try {
      final response = await dioClient.get(
        ApiConstants.playbackResume(contentId, profileId),
      );
      final resumeResponse = PlaybackResumeResponse.fromJson(response.data);
      return {'position': resumeResponse.position};
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> reportError(Map<String, dynamic> data) async {
    try {
      await dioClient.post(
        ApiConstants.playbackError,
        data: data,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException error) {
    if (error.response != null) {
      final statusCode = error.response!.statusCode;
      final message = error.response!.data['message'] ?? 'An error occurred';

      switch (statusCode) {
        case 401:
          return UnauthorizedException(message: message);
        case 404:
          return NotFoundException(message: message);
        default:
          return ServerException(message: message, statusCode: statusCode);
      }
    } else {
      return NetworkException(message: 'No internet connection');
    }
  }
}
