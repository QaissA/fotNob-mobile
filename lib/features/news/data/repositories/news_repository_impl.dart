import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/news/data/sources/news_remote_source.dart';
import 'package:fotmob_clone/features/news/domain/entities/article.dart';
import 'package:fotmob_clone/features/news/domain/repositories/news_repository.dart';

class NewsRepositoryImpl implements NewsRepository {
  const NewsRepositoryImpl(this._remote);

  final NewsRemoteSource _remote;

  @override
  Future<Either<ApiException, List<Article>>> getNews({
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final articles = await _remote.getNews(limit: limit, offset: offset);
      return Right(articles);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, Article>> getArticleById(String id) async {
    try {
      final article = await _remote.getArticleById(id);
      return Right(article);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }
}
