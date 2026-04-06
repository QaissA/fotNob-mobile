import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/search/domain/entities/search_results.dart';
import 'package:fotmob_clone/features/search/domain/repositories/search_repository.dart';

class SearchQuery {
  const SearchQuery(this._repository);

  final SearchRepository _repository;

  Future<Either<ApiException, SearchResults>> call(String query) =>
      _repository.search(query);
}
