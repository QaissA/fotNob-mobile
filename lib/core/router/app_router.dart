import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/router/route_names.dart';
import 'package:fotmob_clone/features/auth/presentation/pages/login_page.dart';
import 'package:fotmob_clone/features/splash/presentation/pages/splash_screen.dart';
import 'package:fotmob_clone/features/auth/presentation/pages/register_page.dart';
import 'package:fotmob_clone/features/leagues/presentation/pages/leagues_page.dart';
import 'package:fotmob_clone/features/match_detail/presentation/pages/match_detail_page.dart';
import 'package:fotmob_clone/features/standings/presentation/pages/league_detail_page.dart';
import 'package:fotmob_clone/features/news/presentation/pages/news_page.dart';
import 'package:fotmob_clone/features/player/presentation/pages/player_page.dart';
import 'package:fotmob_clone/features/profile/presentation/pages/profile_page.dart';
import 'package:fotmob_clone/features/scores/presentation/pages/scores_page.dart';
import 'package:fotmob_clone/features/search/presentation/pages/search_page.dart';
import 'package:fotmob_clone/features/team/presentation/pages/team_page.dart';
import 'package:fotmob_clone/shared/widgets/app_bottom_nav.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: RouteNames.splash,
      pageBuilder: (context, state) => const NoTransitionPage(
        child: SplashScreen(),
      ),
    ),
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: '/scores',
          name: RouteNames.scores,
          pageBuilder: (context, state) => const NoTransitionPage(
            child: ScoresPage(),
          ),
        ),
        GoRoute(
          path: '/leagues',
          name: RouteNames.leagues,
          pageBuilder: (context, state) => const NoTransitionPage(
            child: LeaguesPage(),
          ),
        ),
        GoRoute(
          path: '/favourites',
          name: RouteNames.favourites,
          pageBuilder: (context, state) => const NoTransitionPage(
            child: _FavouritesPage(),
          ),
        ),
        GoRoute(
          path: '/news',
          name: RouteNames.news,
          pageBuilder: (context, state) => const NoTransitionPage(
            child: NewsPage(),
          ),
        ),
        GoRoute(
          path: '/profile',
          name: RouteNames.profile,
          pageBuilder: (context, state) => const NoTransitionPage(
            child: ProfilePage(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: '/league/:code',
      name: RouteNames.leagueDetail,
      builder: (context, state) {
        final extra = state.extra as Map<String, String?>?;
        return LeagueDetailPage(
          code: state.pathParameters['code']!,
          name: extra?['name'],
          logoUrl: extra?['logoUrl'],
        );
      },
    ),
    GoRoute(
      path: '/match/:id',
      name: RouteNames.matchDetail,
      builder: (context, state) =>
          MatchDetailPage(matchId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/player/:id',
      name: RouteNames.player,
      builder: (context, state) =>
          PlayerPage(playerId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/team/:id',
      name: RouteNames.team,
      builder: (context, state) =>
          TeamPage(teamId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/article/:id',
      name: RouteNames.article,
      builder: (context, state) =>
          NewsPage(articleId: state.pathParameters['id']),
    ),
    GoRoute(
      path: '/search',
      name: RouteNames.search,
      builder: (context, state) => const SearchPage(),
    ),
    GoRoute(
      path: '/login',
      name: RouteNames.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/register',
      name: RouteNames.register,
      builder: (context, state) => const RegisterPage(),
    ),
  ],
);

class AppShell extends StatelessWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}

class _FavouritesPage extends StatelessWidget {
  const _FavouritesPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Favourites — coming soon')),
    );
  }
}
