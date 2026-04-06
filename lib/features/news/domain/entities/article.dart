import 'package:equatable/equatable.dart';

class Article extends Equatable {
  const Article({
    required this.id,
    required this.title,
    required this.publishedAt,
    this.summary,
    this.body,
    this.imageUrl,
    this.source,
    this.url,
  });

  final String id;
  final String title;
  final String publishedAt;
  final String? summary;
  final String? body;
  final String? imageUrl;
  final String? source;
  final String? url;

  @override
  List<Object?> get props => [id, title, publishedAt];
}
