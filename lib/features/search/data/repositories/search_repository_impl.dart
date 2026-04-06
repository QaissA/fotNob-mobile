import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/search/data/sources/search_remote_source.dart';
import 'package:fotmob_clone/features/search/domain/entities/search_results.dart';
import 'package:fotmob_clone/features/search/domain/repositories/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  const SearchRepositoryImpl(this._remote);

  final SearchRemoteSource _remote;

  @override
  Future<Either<ApiException, SearchResults>> search(String query) async {
    try {
      final results = await _remote.search(query);
      return Right(results);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }
}
