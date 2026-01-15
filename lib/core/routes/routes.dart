import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:score/core/di/service_locator.dart';
import 'package:score/core/routes/route_names.dart';
import 'package:score/feature/home/presentation/logic/home_cubit.dart';
import 'package:score/feature/home/presentation/views/home_view.dart';
import 'package:score/feature/league/presentation/logic/league_table_cubit.dart';
import 'package:score/feature/league/presentation/logic/leagues_cubit.dart';
import 'package:score/feature/league/presentation/views/league_table_view.dart';
import 'package:score/feature/league/presentation/views/leagues_view.dart';
import 'package:score/feature/sports/presentation/logic/match_detail_cubit.dart';
import 'package:score/feature/sports/presentation/logic/matches_cubit.dart';
import 'package:score/feature/sports/presentation/views/match_detail_view.dart';
import 'package:score/feature/sports/presentation/views/matches_view.dart';

class AppRouter {
  final GoRouter router;

  AppRouter()
    : router = GoRouter(
        initialLocation: RouteNames.home,
        routes: [
          GoRoute(
            path: RouteNames.home,
            builder: (BuildContext context, GoRouterState state) {
              return BlocProvider(
                create: (context) => getIt<HomeCubit>()..getSports(),
                child: const HomeView(),
              );
            },
          ),
          // Generic matches route for all sports
          GoRoute(
            path: RouteNames.matches,
            builder: (BuildContext context, GoRouterState state) {
              final category = state.pathParameters['category'] ?? 'football';
              final title = _getSportTitle(category);

              return BlocProvider(
                create: (context) =>
                    getIt<MatchesCubit>(param1: category)..getMatches(),
                child: MatchesView(category: category, title: title),
              );
            },
          ),
          // Match detail route
          GoRoute(
            path: RouteNames.matchDetail,
            builder: (BuildContext context, GoRouterState state) {
              final category = state.pathParameters['category'] ?? 'football';
              final matchId = state.pathParameters['id'] ?? '';

              return BlocProvider(
                create: (context) =>
                    getIt<MatchDetailCubit>(param1: category, param2: matchId)
                      ..getMatchDetail(),
                child: MatchDetailView(category: category, matchId: matchId),
              );
            },
          ),
          // Leagues route
          GoRoute(
            path: RouteNames.leagues,
            builder: (BuildContext context, GoRouterState state) {
              return BlocProvider(
                create: (context) => getIt<LeaguesCubit>()..getLeagues(),
                child: const LeaguesView(),
              );
            },
          ),
          // League table route
          GoRoute(
            path: RouteNames.leagueTable,
            builder: (BuildContext context, GoRouterState state) {
              final leagueId = state.pathParameters['leagueId'] ?? '';

              return BlocProvider(
                create: (context) =>
                    getIt<LeagueTableCubit>(param1: leagueId)..getLeagueTable(),
                child: LeagueTableView(leagueId: leagueId),
              );
            },
          ),
        ],
      );

  static String _getSportTitle(String category) {
    final titles = {
      'football': 'Football Matches',
      'basketball': 'Basketball Matches',
      'american-football': 'American Football Matches',
      'hockey': 'Hockey Matches',
      'baseball': 'Baseball Matches',
      'motor-sports': 'Motor Sports',
      'fight': 'Fight (UFC, Boxing)',
      'tennis': 'Tennis Matches',
      'rugby': 'Rugby Matches',
      'golf': 'Golf Matches',
      'billiards': 'Billiards Matches',
      'afl': 'AFL Matches',
      'darts': 'Darts Matches',
      'cricket': 'Cricket Matches',
      'other': 'Other Sports',
    };
    return titles[category] ?? '${category.toUpperCase()} Matches';
  }
}
