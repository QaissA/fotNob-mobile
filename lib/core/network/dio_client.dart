import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/storage/secure_storage.dart';
import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

class DioClient {
  DioClient(this._secureStorage, this._talker) {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(milliseconds: ApiConstants.connectTimeoutMs),
        receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeoutMs),
        headers: {'Content-Type': 'application/json'},
      ),
    );
    _dio
      ..interceptors.add(_authInterceptor())
      ..interceptors.add(_errorInterceptor())
      ..interceptors.add(
        TalkerDioLogger(
          talker: _talker,
          settings: const TalkerDioLoggerSettings(
            printRequestHeaders: true,
            printResponseHeaders: false,
            printRequestData: true,
            printResponseData: true,
            printResponseMessage: true,
          ),
        ),
      );
  }

  late final Dio _dio;
  final SecureStorageService _secureStorage;
  final Talker _talker;

  Dio get instance => _dio;

  InterceptorsWrapper _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _secureStorage.getAccessToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          final refreshed = await _refreshTokens();
          if (refreshed) {
            final newToken = await _secureStorage.getAccessToken();
            error.requestOptions.headers['Authorization'] = 'Bearer $newToken';
            try {
              final response = await _dio.fetch<dynamic>(error.requestOptions);
              return handler.resolve(response);
            } catch (_) {}
          }
          await _secureStorage.clearTokens();
        }
        handler.next(error);
      },
    );
  }

  InterceptorsWrapper _errorInterceptor() {
    return InterceptorsWrapper(
      onError: (error, handler) {
        ApiException mapped;
        final status = error.response?.statusCode;
        if (error.type == DioExceptionType.connectionError ||
            error.type == DioExceptionType.receiveTimeout ||
            error.type == DioExceptionType.sendTimeout) {
          mapped = const NetworkException();
        } else if (status == 401) {
          mapped = const UnauthorisedException();
        } else if (status == 404) {
          mapped = const NotFoundException();
        } else if (status == 409) {
          mapped = const ConflictException();
        } else if (status == 429) {
          mapped = const RateLimitException();
        } else if (status != null && status >= 500) {
          mapped = const ServerException();
        } else {
          mapped = UnknownException(error.message ?? 'Unknown error');
        }
        handler.reject(
          DioException(
            requestOptions: error.requestOptions,
            error: mapped,
            message: mapped.message,
            type: error.type,
            response: error.response,
          ),
        );
      },
    );
  }

  Future<bool> _refreshTokens() async {
    final refreshToken = await _secureStorage.getRefreshToken();
    if (refreshToken == null) return false;
    try {
      final response = await Dio().post<Map<String, dynamic>>(
        '${ApiConstants.baseUrl}${ApiConstants.refresh}',
        data: {'refreshToken': refreshToken},
      );
      final data = response.data;
      if (data != null) {
        await _secureStorage.saveTokens(
          accessToken: data['accessToken'] as String,
          refreshToken: data['refreshToken'] as String,
        );
        return true;
      }
    } catch (_) {}
    return false;
  }
}
