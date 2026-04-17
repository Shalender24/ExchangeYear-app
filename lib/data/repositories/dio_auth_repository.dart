import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user.dart';
import 'auth_repository.dart';
import '../../core/constants/api_constants.dart';

class DioAuthRepository implements AuthRepository {
  final Dio _dio;
  final FlutterSecureStorage _storage;

  DioAuthRepository(this._dio, this._storage);

  @override
  Future<User?> getCurrentUser() async {
    try {
      final response = await _dio.get(ApiConstants.me);
      if (response.statusCode == 200 && response.data['success'] == true) {
        return User.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<User> login(String email, String password) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.data['success'] == true) {
        final data = response.data['data'];
        final user = User.fromJson(data['user']);
        final token = data['token'];

        await _storage.write(key: 'auth_token', value: token);
        return user;
      } else {
        throw Exception(response.data['message'] ?? 'Login failed');
      }
    } on DioException catch (e) {
      if (e.response?.data?['errors'] != null) {
        final errors = e.response!.data['errors'] as Map<String, dynamic>;
        // Join all error messages into a single string
        final message = errors.values.expand((e) => e as List).join('\n');
        throw Exception(message);
      }
      final message = e.response?.data?['message'] ?? 'Connection error';
      throw Exception(message);
    }
  }

  @override
  Future<User> register({
    required String name,
    required String email,
    required String password,
    required String role,
    String? documentPath,
  }) async {
    try {
      dynamic data;
      
      if (documentPath != null) {
        data = FormData.fromMap({
          'name': name,
          'email': email,
          'password': password,
          'role': role,
          'verification_document': await MultipartFile.fromFile(
            documentPath,
            filename: documentPath.split('/').last,
          ),
        });
      } else {
        data = {
          'name': name,
          'email': email,
          'password': password,
          'role': role,
        };
      }

      final response = await _dio.post(
        ApiConstants.register,
        data: data,
      );

      if (response.data['success'] == true) {
        final data = response.data['data'];
        final user = User.fromJson(data['user']);
        final token = data['token'];

        await _storage.write(key: 'auth_token', value: token);
        return user;
      } else {
        throw Exception(response.data['message'] ?? 'Registration failed');
      }
    } on DioException catch (e) {
      if (e.response?.data?['errors'] != null) {
        final errors = e.response!.data['errors'] as Map<String, dynamic>;
        final message = errors.values.expand((e) => e as List).join('\n');
        throw Exception(message);
      }
      final message = e.response?.data?['message'] ?? 'Connection error';
      throw Exception(message);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _dio.post(ApiConstants.logout);
    } finally {
      await _storage.delete(key: 'auth_token');
    }
  }
}
