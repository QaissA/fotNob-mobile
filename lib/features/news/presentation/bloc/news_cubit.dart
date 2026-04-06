import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/features/news/domain/usecases/get_article_by_id.dart';
import 'package:fotmob_clone/features/news/domain/usecases/get_news.dart';
import 'package:fotmob_clone/features/news/presentation/bloc/news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this._getNews) : super(const NewsInitial());

  final GetNews _getNews;

  Future<void> load() async {
    emit(const NewsLoading());
    final result = await _getNews();
    result.fold(
      (failure) => emit(NewsError(failure.message)),
      (articles) => emit(NewsLoaded(articles)),
    );
  }
}

class ArticleCubit extends Cubit<ArticleState> {
  ArticleCubit(this._getArticleById) : super(const ArticleInitial());

  final GetArticleById _getArticleById;

  Future<void> load(String id) async {
    emit(const ArticleLoading());
    final result = await _getArticleById(id);
    result.fold(
      (failure) => emit(ArticleError(failure.message)),
      (article) => emit(ArticleLoaded(article)),
    );
  }
}
