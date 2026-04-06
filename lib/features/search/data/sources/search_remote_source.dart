import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/features/leagues/data/models/competition_model.dart';
import 'package:fotmob_clone/features/player/data/models/person_model.dart';
import 'package:fotmob_clone/features/search/domain/entities/search_results.dart';
import 'package:fotmob_clone/features/team/data/models/team_model.dart';

class SearchRemoteSource {
  const SearchRemoteSource(this._client);

  final DioClient _client;

  Future<SearchResults> search(String query) async {
    try {
      final response = await _client.instance.get<Map<String, dynamic>>(
        ApiConstants.search,
        queryParameters: {'q': query},
      );
      final data = response.data ?? {};

      final rawPlayers = data['players'] as List<dynamic>? ?? [];
      final rawTeams = data['teams'] as List<dynamic>? ?? [];
      final rawLeagues = data['leagues'] as List<dynamic>? ?? [];

      return SearchResults(
        players: rawPlayers
            .map((e) => PersonModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        teams: rawTeams
            .map((e) => TeamModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        leagues: rawLeagues
            .map(
              (e) => CompetitionModel.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }
}
