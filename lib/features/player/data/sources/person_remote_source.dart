import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/features/player/data/models/person_model.dart';
import 'package:fotmob_clone/features/scores/data/models/match_model.dart';

class PersonRemoteSource {
  const PersonRemoteSource(this._client);

  final DioClient _client;

  Future<PersonModel> getPersonDetail(String id) async {
    try {
      final response = await _client.instance.get<Map<String, dynamic>>(
        ApiConstants.personById(id),
      );
      return PersonModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<List<MatchModel>> getPersonMatches(String id) async {
    try {
      final response = await _client.instance.get<List<dynamic>>(
        ApiConstants.personMatches(id),
      );
      return (response.data ?? [])
          .map((item) => MatchModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }
}
