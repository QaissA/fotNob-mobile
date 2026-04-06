import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/news/domain/entities/article.dart';

sealed class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object?> get props => [];
}

final class NewsInitial extends NewsState {
  const NewsInitial();
}

final class NewsLoading extends NewsState {
  const NewsLoading();
}

final class NewsLoaded extends NewsState {
  const NewsLoaded(this.articles);

  final List<Article> articles;

  @override
  List<Object?> get props => [articles];
}

final class NewsError extends NewsState {
  const NewsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

// ── Article detail states ──────────────────────────────────────────────────────

sealed class ArticleState extends Equatable {
  const ArticleState();

  @override
  List<Object?> get props => [];
}

final class ArticleInitial extends ArticleState {
  const ArticleInitial();
}

final class ArticleLoading extends ArticleState {
  const ArticleLoading();
}

final class ArticleLoaded extends ArticleState {
  const ArticleLoaded(this.article);

  final Article article;

  @override
  List<Object?> get props => [article];
}

final class ArticleError extends ArticleState {
  const ArticleError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
