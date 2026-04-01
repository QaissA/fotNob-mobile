import 'package:fotmob_clone/core/storage/hive_service.dart';
import 'package:fotmob_clone/core/utils/date_utils.dart';
import 'package:fotmob_clone/features/scores/data/models/league_group_model.dart';

class ScoresLocalSource {
  const ScoresLocalSource(this._hive);

  final HiveService _hive;

  Future<void> cacheMatches(
    DateTime date,
    List<LeagueGroupModel> groups,
  ) async {
    final rawList = groups.map(_encodeGroup).toList();
    await _hive.cacheMatches(AppDateUtils.toApiDate(date), rawList);
  }

  List<LeagueGroupModel>? getMatchesFromCache(DateTime date) {
    final raw = _hive.getMatchesFromCache(AppDateUtils.toApiDate(date));
    if (raw == null) return null;
    return raw
        .map(
          (item) => LeagueGroupModel.fromJson(item),
        )
        .toList();
  }

  Map<String, dynamic> _encodeGroup(LeagueGroupModel g) {
    return {
      'leagueId': g.leagueId,
      'leagueName': g.leagueName,
      'logoUrl': g.logoUrl,
      'matches': g.matches.map((m) {
        return {
          'id': m.id,
          'homeScore': m.homeScore,
          'awayScore': m.awayScore,
          'status': m.status,
          'minute': m.minute,
          'kickoffTime': m.kickoffTime,
          'venue': m.venue,
          'round': m.round,
          'homeTeam': {
            'id': m.homeTeam.id,
            'name': m.homeTeam.name,
            'shortName': m.homeTeam.shortName,
            'logoUrl': m.homeTeam.logoUrl,
          },
          'awayTeam': {
            'id': m.awayTeam.id,
            'name': m.awayTeam.name,
            'shortName': m.awayTeam.shortName,
            'logoUrl': m.awayTeam.logoUrl,
          },
        };
      }).toList(),
    };
  }
}
