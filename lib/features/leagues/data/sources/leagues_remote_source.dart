import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/features/leagues/data/models/competition_model.dart';

class LeaguesRemoteSource {
  const LeaguesRemoteSource(this._client);

  final DioClient _client;

  Future<List<CompetitionModel>> getCompetitions() async {
    try {
      final response = await _client.instance.get<List<dynamic>>(
        ApiConstants.competitions,
      );
      return (response.data ?? [])
          .map(
            (item) =>
                CompetitionModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }
}
