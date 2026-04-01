import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/core/network/socket_client.dart';
import 'package:fotmob_clone/core/storage/hive_service.dart';
import 'package:fotmob_clone/core/storage/secure_storage.dart';
import 'package:fotmob_clone/features/match_detail/data/repositories/match_detail_repository_impl.dart';
import 'package:fotmob_clone/features/match_detail/data/sources/match_detail_remote_source.dart';
import 'package:fotmob_clone/features/match_detail/domain/repositories/match_detail_repository.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_detail.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_events.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_stats.dart';
import 'package:fotmob_clone/features/scores/data/repositories/scores_repository_impl.dart';
import 'package:fotmob_clone/features/scores/data/sources/scores_local_source.dart';
import 'package:fotmob_clone/features/scores/data/sources/scores_remote_source.dart';
import 'package:fotmob_clone/features/scores/domain/repositories/scores_repository.dart';
import 'package:fotmob_clone/features/scores/domain/usecases/get_matches_by_date.dart';
import 'package:fotmob_clone/features/standings/data/repositories/standings_repository_impl.dart';
import 'package:fotmob_clone/features/standings/data/sources/standings_remote_source.dart';
import 'package:fotmob_clone/features/standings/domain/repositories/standings_repository.dart';
import 'package:fotmob_clone/features/standings/domain/usecases/get_competition_matches.dart';
import 'package:fotmob_clone/features/standings/domain/usecases/get_standings.dart';
import 'package:get_it/get_it.dart';
import 'package:talker/talker.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  // ── Core singletons ───────────────────────────────────────────────────────
  sl
    ..registerSingleton<Talker>(Talker())
    ..registerSingleton<SecureStorageService>(SecureStorageService())
    ..registerSingleton<HiveService>(HiveService())
    ..registerSingleton<DioClient>(DioClient(sl<SecureStorageService>(), sl<Talker>()))
    ..registerSingleton<SocketClient>(SocketClient());

  // ── Scores feature ────────────────────────────────────────────────────────
  sl
    ..registerLazySingleton<ScoresRemoteSource>(
      () => ScoresRemoteSource(sl<DioClient>()),
    )
    ..registerLazySingleton<ScoresLocalSource>(
      () => ScoresLocalSource(sl<HiveService>()),
    )
    ..registerLazySingleton<ScoresRepository>(
      () => ScoresRepositoryImpl(
        sl<ScoresRemoteSource>(),
        sl<ScoresLocalSource>(),
      ),
    )
    ..registerFactory(() => GetMatchesByDate(sl<ScoresRepository>()));

  // ── Standings feature ─────────────────────────────────────────────────────
  sl
    ..registerLazySingleton<StandingsRemoteSource>(
      () => StandingsRemoteSource(sl<DioClient>()),
    )
    ..registerLazySingleton<StandingsRepository>(
      () => StandingsRepositoryImpl(sl<StandingsRemoteSource>()),
    )
    ..registerFactory(() => GetStandings(sl<StandingsRepository>()))
    ..registerFactory(() => GetCompetitionMatches(sl<StandingsRepository>()));

  // ── Match detail feature ──────────────────────────────────────────────────
  sl
    ..registerLazySingleton<MatchDetailRemoteSource>(
      () => MatchDetailRemoteSource(sl<DioClient>()),
    )
    ..registerLazySingleton<MatchDetailRepository>(
      () => MatchDetailRepositoryImpl(sl<MatchDetailRemoteSource>()),
    )
    ..registerFactory(() => GetMatchDetail(sl<MatchDetailRepository>()))
    ..registerFactory(() => GetMatchEvents(sl<MatchDetailRepository>()))
    ..registerFactory(() => GetMatchStats(sl<MatchDetailRepository>()));
}
