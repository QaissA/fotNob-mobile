import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/search/domain/entities/search_results.dart';

abstract class SearchRepository {
  Future<Either<ApiException, SearchResults>> search(String query);
}
