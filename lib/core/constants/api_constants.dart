import 'package:fotmob_clone/config/app_config.dart';

abstract final class ApiConstants {
  static String get baseUrl => AppConfig.apiV1;
  static String get wsUrl => AppConfig.wsBaseUrl;

  static const int connectTimeoutMs = 10000;
  static const int receiveTimeoutMs = 15000;

  // ── Auth ──────────────────────────────────────────────────────────────────
  static const String register = '/users/register';
  static const String login = '/users/login';
  static const String refresh = '/users/refresh';
  static const String logout = '/users/logout';
  static const String me = '/users/me';
  static const String favourites = '/users/me/favourites';

  // ── Scores ────────────────────────────────────────────────────────────────
  static const String matches = '/scores/matches';
  static String matchById(String id) => '/scores/matches/$id';
  static String matchEvents(String id) => '/scores/matches/$id/events';
  static String competitionStandings(String code) =>
      '/scores/competitions/$code/standings';
  static String competitionMatches(String code) =>
      '/scores/competitions/$code/matches';

  // ── Stats ─────────────────────────────────────────────────────────────────
  static String matchStats(String id) => '/stats/matches/$id';
  static String matchRatings(String id) => '/stats/matches/$id/ratings';
  static String leagueTable(String id) => '/stats/leagues/$id/table';
  static String teamForm(String id) => '/stats/teams/$id/form';

  // ── News ──────────────────────────────────────────────────────────────────
  static const String news = '/news';
  static String newsById(String id) => '/news/$id';

  // ── Search ────────────────────────────────────────────────────────────────
  static const String search = '/search';

  // ── Competitions ──────────────────────────────────────────────────────────
  static const String competitions = '/competitions';
  static String competition(String code) => '/competitions/$code';
  static String topScorers(String code) => '/competitions/$code/scorers';
  static String headToHead(String code, String matchId) =>
      '/competitions/$code/head2head/$matchId';

  // ── Teams ─────────────────────────────────────────────────────────────────
  static const String teams = '/teams';
  static String teamById(String id) => '/teams/$id';
  static String teamMatches(String id) => '/teams/$id/matches';

  // ── Scores (extended) ─────────────────────────────────────────────────────
  static const String matchesList = '/scores/matches/list';
  static String matchHead2Head(String id) => '/scores/matches/$id/head2head';
  static String matchLineups(String id) => '/scores/matches/$id/lineups';

  // ── Persons ───────────────────────────────────────────────────────────────
  static String personById(String id) => '/persons/$id';
  static String personMatches(String id) => '/persons/$id/matches';

  // ── Notifications ─────────────────────────────────────────────────────────
  static const String fcmTokens = '/notifications/fcm-tokens';
  static String fcmTokenById(String token) => '/notifications/fcm-tokens/$token';
  static const String notificationPrefs = '/notifications/prefs';
}
