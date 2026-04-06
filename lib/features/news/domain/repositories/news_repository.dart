import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/news/domain/entities/article.dart';

abstract class NewsRepository {
  Future<Either<ApiException, List<Article>>> getNews({
    int limit = 20,
    int offset = 0,
  });

  Future<Either<ApiException, Article>> getArticleById(String id);
}
