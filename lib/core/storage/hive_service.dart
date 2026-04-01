import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String _matchesCache = 'matches_cache';
  static const String _matchDetail = 'match_detail';
  static const String _standingsCache = 'standings_cache';
  static const String _playerCache = 'player_cache';
  static const String _teamCache = 'team_cache';
  static const String _newsCache = 'news_cache';
  static const String _userPrefs = 'user_prefs';

  static const int _liveMatchTtlSeconds = 30;
  static const int _matchDetailTtlSeconds = 10;
  static const int _standingsTtlSeconds = 60;

  static Future<void> init() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox<Map<dynamic, dynamic>>(_matchesCache),
      Hive.openBox<Map<dynamic, dynamic>>(_matchDetail),
      Hive.openBox<Map<dynamic, dynamic>>(_standingsCache),
      Hive.openBox<Map<dynamic, dynamic>>(_playerCache),
      Hive.openBox<Map<dynamic, dynamic>>(_teamCache),
      Hive.openBox<Map<dynamic, dynamic>>(_newsCache),
      Hive.openBox<dynamic>(_userPrefs),
    ]);
  }

  // ── Matches cache ─────────────────────────────────────────────────────────

  Future<void> cacheMatches(String date, List<Map<String, dynamic>> data) async {
    final box = Hive.box<Map<dynamic, dynamic>>(_matchesCache);
    await box.put(date, {
      'data': data,
      'ts': DateTime.now().millisecondsSinceEpoch,
    });
  }

  List<Map<String, dynamic>>? getMatchesFromCache(String date) {
    final box = Hive.box<Map<dynamic, dynamic>>(_matchesCache);
    final entry = box.get(date);
    if (entry == null) return null;
    final ts = entry['ts'] as int;
    final age = DateTime.now().millisecondsSinceEpoch - ts;
    if (age > _liveMatchTtlSeconds * 1000) return null;
    return (entry['data'] as List).cast<Map<String, dynamic>>();
  }

  // ── Match detail cache ────────────────────────────────────────────────────

  Future<void> cacheMatchDetail(
    String matchId,
    Map<String, dynamic> data,
  ) async {
    final box = Hive.box<Map<dynamic, dynamic>>(_matchDetail);
    await box.put(matchId, {
      'data': data,
      'ts': DateTime.now().millisecondsSinceEpoch,
    });
  }

  Map<String, dynamic>? getMatchDetailFromCache(String matchId) {
    final box = Hive.box<Map<dynamic, dynamic>>(_matchDetail);
    final entry = box.get(matchId);
    if (entry == null) return null;
    final ts = entry['ts'] as int;
    final age = DateTime.now().millisecondsSinceEpoch - ts;
    if (age > _matchDetailTtlSeconds * 1000) return null;
    return entry['data'] as Map<String, dynamic>;
  }

  // ── Standings cache ───────────────────────────────────────────────────────

  Future<void> cacheStandings(
    String leagueId,
    List<Map<String, dynamic>> data,
  ) async {
    final box = Hive.box<Map<dynamic, dynamic>>(_standingsCache);
    await box.put(leagueId, {
      'data': data,
      'ts': DateTime.now().millisecondsSinceEpoch,
    });
  }

  List<Map<String, dynamic>>? getStandingsFromCache(String leagueId) {
    final box = Hive.box<Map<dynamic, dynamic>>(_standingsCache);
    final entry = box.get(leagueId);
    if (entry == null) return null;
    final ts = entry['ts'] as int;
    final age = DateTime.now().millisecondsSinceEpoch - ts;
    if (age > _standingsTtlSeconds * 1000) return null;
    return (entry['data'] as List).cast<Map<String, dynamic>>();
  }

  // ── User prefs ────────────────────────────────────────────────────────────

  Box<dynamic> get userPrefs => Hive.box<dynamic>(_userPrefs);

  List<String> get favouriteTeamIds =>
      (userPrefs.get('fav_teams', defaultValue: <String>[]) as List)
          .cast<String>();

  Future<void> saveFavouriteTeamIds(List<String> ids) =>
      userPrefs.put('fav_teams', ids);
}
