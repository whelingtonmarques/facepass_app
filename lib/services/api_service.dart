import 'package:dio/dio.dart';
import 'package:face_app/config/constants.dart';
import 'package:face_app/models/user.dart';
import 'package:face_app/models/register_result.dart';
import 'package:face_app/models/verify_result.dart';

class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.apiBaseUrl,
        connectTimeout: AppConstants.apiTimeout,
        receiveTimeout: AppConstants.apiTimeout,
        sendTimeout: AppConstants.apiTimeout,
        responseType: ResponseType.json,
      ),
    );
  }

  Future<RegisterResult> registerUser({required User user, required String photoPath}) async {
    try {
      final formData = FormData.fromMap({
        'userId': user.userId,
        'name': user.name,
        'photo': await MultipartFile.fromFile(photoPath, filename: 'photo.jpg'),
      });

      final response = await _dio.post(AppConstants.registerEndpoint, data: formData);
      final data = response.data;

      if (data is Map<String, dynamic>) {
        return RegisterResult.fromJson(data);
      }
      return RegisterResult.error('Resposta inesperada do servidor');
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map<String, dynamic> && data.containsKey('message')) {
        return RegisterResult.error(data['message'] as String);
      }
      final statusCode = e.response?.statusCode;
      final body = e.response?.data?.toString() ?? e.message;
      if (statusCode != null) {
        return RegisterResult.error('Erro: $statusCode - $body');
      }
      return RegisterResult.error('${AppConstants.errorSendingRequest}: $body');
    } catch (e) {
      return RegisterResult.error('${AppConstants.errorSendingRequest}: $e');
    }
  }

  Future<VerifyResult> verifyUser({required String photoPath, String? userId}) async {
    try {
      final map = <String, dynamic>{
        'photo': await MultipartFile.fromFile(photoPath, filename: 'photo.jpg'),
      };

      if (userId != null && userId.isNotEmpty) {
        map['userId'] = userId;
      }

      final formData = FormData.fromMap(map);

      final response = await _dio.post(AppConstants.verifyEndpoint, data: formData);
      final data = response.data;

      if (data is Map<String, dynamic>) {
        return VerifyResult.fromJson(data);
      }
      return VerifyResult.error('Resposta inesperada do servidor');
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map<String, dynamic> && data.containsKey('message')) {
        return VerifyResult.error(data['message'] as String);
      }
      final statusCode = e.response?.statusCode;
      final body = e.response?.data?.toString() ?? e.message;
      if (statusCode != null) {
        return VerifyResult.error('Erro: $statusCode - $body');
      }
      return VerifyResult.error('${AppConstants.errorSendingRequest}: $body');
    } catch (e) {
      return VerifyResult.error('${AppConstants.errorSendingRequest}: $e');
    }
  }
}
