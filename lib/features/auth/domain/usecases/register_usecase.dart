import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/auth/domain/entities/user.dart';
import 'package:fotmob_clone/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  const RegisterUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<ApiException, User>> call(
    String email,
    String password,
    String? displayName,
  ) =>
      _repository.register(email, password, displayName);
}
