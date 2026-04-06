import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/news/domain/entities/article.dart';
import 'package:fotmob_clone/features/news/domain/repositories/news_repository.dart';

class GetNews {
  const GetNews(this._repository);

  final NewsRepository _repository;

  Future<Either<ApiException, List<Article>>> call({
    int limit = 20,
    int offset = 0,
  }) =>
      _repository.getNews(limit: limit, offset: offset);
}
