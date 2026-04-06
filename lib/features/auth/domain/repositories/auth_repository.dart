import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/auth/domain/entities/user.dart';

abstract interface class AuthRepository {
  Future<Either<ApiException, User>> login(String email, String password);
  Future<Either<ApiException, User>> register(
    String email,
    String password,
    String? displayName,
  );
  Future<Either<ApiException, void>> logout();
  Future<Either<ApiException, User>> getMe();
}
