import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:onekoora/core/api/api_service.dart';
import 'package:onekoora/features/favorites/presentation/pages/favorites_screen.dart';
import 'package:onekoora/features/home/presentation/pages/home_screen.dart';
import 'package:onekoora/features/leagues/presentation/pages/leagues_screen.dart';
import 'package:onekoora/features/settings/presentation/pages/settings_screen.dart';
import 'package:onekoora/features/splash/presentation/pages/splash_screen.dart';
import 'package:onekoora/features/match_details/presentation/cubit/match_details_cubit.dart';
import 'package:onekoora/features/match_details/presentation/pages/match_details_screen.dart';
import 'package:onekoora/features/news/presentation/pages/news_screen.dart';
import 'package:onekoora/features/league_details/presentation/pages/league_details_screen.dart';
import 'package:onekoora/features/team_details/presentation/pages/team_details_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/leagues',
        name: 'leagues',
        builder: (context, state) => const LeaguesScreen(),
      ),
      GoRoute(
        path: '/favorites',
        name: 'favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/match/:id',
        name: 'match-details',
        builder: (context, state) {
          final matchId = int.parse(state.pathParameters['id']!);
          return BlocProvider(
            create: (_) =>
            MatchDetailsCubit(ApiService())..fetchMatchDetails(matchId),
            child: MatchDetailsScreen(matchId: matchId),
          );
        },
      ),
      GoRoute(
        path: '/news',
        name: 'news',
        builder: (context, state) => const NewsScreen(),
      ),
      GoRoute(
        path: '/league-details',
        name: 'league-details',
        builder: (context, state) => const LeagueDetailsScreen(),
      ),
      GoRoute(
        path: '/team-details',
        name: 'team-details',
        builder: (context, state) => const TeamDetailsScreen(),
      ),
    ],
  );
}
