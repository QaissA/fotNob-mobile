import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/news/domain/entities/article.dart';
import 'package:fotmob_clone/features/news/domain/repositories/news_repository.dart';

class GetArticleById {
  const GetArticleById(this._repository);

  final NewsRepository _repository;

  Future<Either<ApiException, Article>> call(String id) =>
      _repository.getArticleById(id);
}
