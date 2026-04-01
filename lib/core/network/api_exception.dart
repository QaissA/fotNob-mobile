import 'package:equatable/equatable.dart';

sealed class ApiException extends Equatable implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class NetworkException extends ApiException {
  const NetworkException([super.message = 'No internet connection']);
}

final class UnauthorisedException extends ApiException {
  const UnauthorisedException([super.message = 'Unauthorised']);
}

final class NotFoundException extends ApiException {
  const NotFoundException([super.message = 'Resource not found']);
}

final class ConflictException extends ApiException {
  const ConflictException([super.message = 'Conflict']);
}

final class RateLimitException extends ApiException {
  const RateLimitException([super.message = 'Rate limit exceeded']);
}

final class ServerException extends ApiException {
  const ServerException([super.message = 'Server error']);
}

final class UnknownException extends ApiException {
  const UnknownException([super.message = 'Unknown error']);
}
