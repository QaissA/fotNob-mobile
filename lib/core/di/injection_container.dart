import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/core/network/socket_client.dart';
import 'package:fotmob_clone/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:fotmob_clone/features/auth/data/sources/auth_remote_source.dart';
import 'package:fotmob_clone/features/auth/domain/repositories/auth_repository.dart';
import 'package:fotmob_clone/features/auth/domain/usecases/get_me_usecase.dart';
import 'package:fotmob_clone/features/auth/domain/usecases/login_usecase.dart';
import 'package:fotmob_clone/features/auth/domain/usecases/logout_usecase.dart';
import 'package:fotmob_clone/features/auth/domain/usecases/register_usecase.dart';
import 'package:fotmob_clone/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:fotmob_clone/features/auth/presentation/bloc/auth_event.dart';
import 'package:fotmob_clone/core/storage/hive_service.dart';
import 'package:fotmob_clone/core/storage/secure_storage.dart';
import 'package:fotmob_clone/features/match_detail/data/repositories/match_detail_repository_impl.dart';
import 'package:fotmob_clone/features/match_detail/data/sources/match_detail_remote_source.dart';
import 'package:fotmob_clone/features/match_detail/domain/repositories/match_detail_repository.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_detail.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_events.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_lineups.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_stats.dart';
import 'package:fotmob_clone/features/leagues/data/repositories/leagues_repository_impl.dart';
import 'package:fotmob_clone/features/leagues/data/sources/leagues_remote_source.dart';
import 'package:fotmob_clone/features/leagues/domain/repositories/leagues_repository.dart';
import 'package:fotmob_clone/features/leagues/domain/usecases/get_competitions.dart';
import 'package:fotmob_clone/features/news/data/repositories/news_repository_impl.dart';
import 'package:fotmob_clone/features/news/data/sources/news_remote_source.dart';
import 'package:fotmob_clone/features/news/domain/repositories/news_repository.dart';
import 'package:fotmob_clone/features/news/domain/usecases/get_article_by_id.dart';
import 'package:fotmob_clone/features/news/domain/usecases/get_news.dart';
import 'package:fotmob_clone/features/player/data/repositories/person_repository_impl.dart';
import 'package:fotmob_clone/features/player/data/sources/person_remote_source.dart';
import 'package:fotmob_clone/features/player/domain/repositories/person_repository.dart';
import 'package:fotmob_clone/features/player/domain/usecases/get_person_detail.dart';
import 'package:fotmob_clone/features/player/domain/usecases/get_person_matches.dart';
import 'package:fotmob_clone/features/search/data/repositories/search_repository_impl.dart';
import 'package:fotmob_clone/features/search/data/sources/search_remote_source.dart';
import 'package:fotmob_clone/features/search/domain/repositories/search_repository.dart';
import 'package:fotmob_clone/features/search/domain/usecases/search_query.dart';
import 'package:fotmob_clone/features/scores/data/repositories/scores_repository_impl.dart';
import 'package:fotmob_clone/features/scores/data/sources/scores_local_source.dart';
import 'package:fotmob_clone/features/scores/data/sources/scores_remote_source.dart';
import 'package:fotmob_clone/features/scores/domain/repositories/scores_repository.dart';
import 'package:fotmob_clone/features/scores/domain/usecases/get_matches_by_date.dart';
import 'package:fotmob_clone/features/scores/domain/usecases/get_matches_list.dart';
import 'package:fotmob_clone/features/standings/data/repositories/standings_repository_impl.dart';
import 'package:fotmob_clone/features/standings/data/sources/standings_remote_source.dart';
import 'package:fotmob_clone/features/standings/domain/repositories/standings_repository.dart';
import 'package:fotmob_clone/features/standings/domain/usecases/get_competition_matches.dart';
import 'package:fotmob_clone/features/standings/domain/usecases/get_standings.dart';
import 'package:fotmob_clone/features/team/data/repositories/team_repository_impl.dart';
import 'package:fotmob_clone/features/team/data/sources/team_remote_source.dart';
import 'package:fotmob_clone/features/team/domain/repositories/team_repository.dart';
import 'package:fotmob_clone/features/team/domain/usecases/get_team_detail.dart';
import 'package:fotmob_clone/features/team/domain/usecases/get_team_matches.dart';
import 'package:fotmob_clone/features/team/domain/usecases/get_teams.dart';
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

  // ── Auth feature ──────────────────────────────────────────────────────────
  sl
    ..registerLazySingleton<AuthRemoteSource>(
      () => AuthRemoteSource(sl<DioClient>(), sl<SecureStorageService>()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(sl<AuthRemoteSource>()),
    )
    ..registerFactory(() => LoginUseCase(sl<AuthRepository>()))
    ..registerFactory(() => RegisterUseCase(sl<AuthRepository>()))
    ..registerFactory(() => LogoutUseCase(sl<AuthRepository>()))
    ..registerFactory(() => GetMeUseCase(sl<AuthRepository>()))
    ..registerLazySingleton<AuthBloc>(
      () => AuthBloc(
        login: sl<LoginUseCase>(),
        register: sl<RegisterUseCase>(),
        logout: sl<LogoutUseCase>(),
        getMe: sl<GetMeUseCase>(),
      )..add(const AuthCheckRequested()),
    );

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
    ..registerFactory(() => GetMatchesByDate(sl<ScoresRepository>()))
    ..registerFactory(() => GetMatchesList(sl<ScoresRepository>()));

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
    ..registerFactory(() => GetMatchStats(sl<MatchDetailRepository>()))
    ..registerFactory(() => GetMatchLineups(sl<MatchDetailRepository>()));

  // ── Team feature ─────────────────────────────────────────────────────────────
  sl
    ..registerLazySingleton<TeamRemoteSource>(
      () => TeamRemoteSource(sl<DioClient>()),
    )
    ..registerLazySingleton<TeamRepository>(
      () => TeamRepositoryImpl(sl<TeamRemoteSource>()),
    )
    ..registerFactory(() => GetTeamDetail(sl<TeamRepository>()))
    ..registerFactory(() => GetTeamMatches(sl<TeamRepository>()))
    ..registerFactory(() => GetTeams(sl<TeamRepository>()));

  // ── Player feature ───────────────────────────────────────────────────────────
  sl
    ..registerLazySingleton<PersonRemoteSource>(
      () => PersonRemoteSource(sl<DioClient>()),
    )
    ..registerLazySingleton<PersonRepository>(
      () => PersonRepositoryImpl(sl<PersonRemoteSource>()),
    )
    ..registerFactory(() => GetPersonDetail(sl<PersonRepository>()))
    ..registerFactory(() => GetPersonMatches(sl<PersonRepository>()));

  // ── News feature ──────────────────────────────────────────────────────────
  sl
    ..registerLazySingleton<NewsRemoteSource>(
      () => NewsRemoteSource(sl<DioClient>()),
    )
    ..registerLazySingleton<NewsRepository>(
      () => NewsRepositoryImpl(sl<NewsRemoteSource>()),
    )
    ..registerFactory(() => GetNews(sl<NewsRepository>()))
    ..registerFactory(() => GetArticleById(sl<NewsRepository>()));

  // ── Leagues feature ───────────────────────────────────────────────────────
  sl
    ..registerLazySingleton<LeaguesRemoteSource>(
      () => LeaguesRemoteSource(sl<DioClient>()),
    )
    ..registerLazySingleton<LeaguesRepository>(
      () => LeaguesRepositoryImpl(sl<LeaguesRemoteSource>()),
    )
    ..registerFactory(() => GetCompetitions(sl<LeaguesRepository>()));

  // ── Search feature ────────────────────────────────────────────────────────
  sl
    ..registerLazySingleton<SearchRemoteSource>(
      () => SearchRemoteSource(sl<DioClient>()),
    )
    ..registerLazySingleton<SearchRepository>(
      () => SearchRepositoryImpl(sl<SearchRemoteSource>()),
    )
    ..registerFactory(() => SearchQuery(sl<SearchRepository>()));
}
