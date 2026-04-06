import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/core/storage/secure_storage.dart';
import 'package:fotmob_clone/features/auth/data/models/user_model.dart';

class AuthRemoteSource {
  const AuthRemoteSource(this._client, this._storage);

  final DioClient _client;
  final SecureStorageService _storage;

  Future<UserModel> login(String email, String password) async {
    try {
      final response = await _client.instance.post<Map<String, dynamic>>(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );
      final data = response.data!;
      final tokens = data['tokens'] as Map<String, dynamic>;
      await _storage.saveTokens(
        accessToken: tokens['accessToken'] as String,
        refreshToken: tokens['refreshToken'] as String,
      );
      return UserModel.fromJson(data['user'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<UserModel> register(
    String email,
    String password,
    String? displayName,
  ) async {
    try {
      final response = await _client.instance.post<Map<String, dynamic>>(
        ApiConstants.register,
        data: {
          'email': email,
          'password': password,
          if (displayName != null && displayName.isNotEmpty)
            'displayName': displayName,
        },
      );
      final data = response.data!;
      final tokens = data['tokens'] as Map<String, dynamic>;
      await _storage.saveTokens(
        accessToken: tokens['accessToken'] as String,
        refreshToken: tokens['refreshToken'] as String,
      );
      return UserModel.fromJson(data['user'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<void> logout() async {
    await _storage.clearTokens();
    try {
      await _client.instance.post<void>(ApiConstants.logout);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<UserModel> getMe() async {
    try {
      final response = await _client.instance.get<Map<String, dynamic>>(
        ApiConstants.me,
      );
      return UserModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }
}
