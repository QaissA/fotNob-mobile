import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/features/news/data/models/article_model.dart';

class NewsRemoteSource {
  const NewsRemoteSource(this._client);

  final DioClient _client;

  Future<List<ArticleModel>> getNews({int limit = 20, int offset = 0}) async {
    try {
      final response = await _client.instance.get<List<dynamic>>(
        ApiConstants.news,
        queryParameters: {'limit': limit, 'offset': offset},
      );
      return (response.data ?? [])
          .map((item) => ArticleModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<ArticleModel> getArticleById(String id) async {
    try {
      final response = await _client.instance.get<Map<String, dynamic>>(
        ApiConstants.newsById(id),
      );
      return ArticleModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }
}
