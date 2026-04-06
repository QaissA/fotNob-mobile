import 'package:fotmob_clone/features/news/domain/entities/article.dart';

class ArticleModel extends Article {
  const ArticleModel({
    required super.id,
    required super.title,
    required super.publishedAt,
    super.summary,
    super.body,
    super.imageUrl,
    super.source,
    super.url,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'] as String,
      title: json['title'] as String,
      publishedAt: json['publishedAt'] as String,
      summary: json['summary'] as String?,
      body: json['body'] as String?,
      imageUrl: json['imageUrl'] as String?,
      source: json['source'] as String?,
      url: json['url'] as String?,
    );
  }
}
