import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/auth/data/sources/auth_remote_source.dart';
import 'package:fotmob_clone/features/auth/domain/entities/user.dart';
import 'package:fotmob_clone/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote);

  final AuthRemoteSource _remote;

  @override
  Future<Either<ApiException, User>> login(
    String email,
    String password,
  ) async {
    try {
      final user = await _remote.login(email, password);
      return Right(user);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, User>> register(
    String email,
    String password,
    String? displayName,
  ) async {
    try {
      final user = await _remote.register(email, password, displayName);
      return Right(user);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, void>> logout() async {
    try {
      await _remote.logout();
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, User>> getMe() async {
    try {
      final user = await _remote.getMe();
      return Right(user);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }
}
