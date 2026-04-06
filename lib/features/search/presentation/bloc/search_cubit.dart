import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/features/search/domain/usecases/search_query.dart';
import 'package:fotmob_clone/features/search/presentation/bloc/search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._searchQuery) : super(const SearchIdle());

  final SearchQuery _searchQuery;

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      emit(const SearchIdle());
      return;
    }
    emit(const SearchLoading());
    final result = await _searchQuery(query.trim());
    result.fold(
      (failure) => emit(SearchError(failure.message)),
      (results) => emit(SearchLoaded(results)),
    );
  }

  void clear() => emit(const SearchIdle());
}
