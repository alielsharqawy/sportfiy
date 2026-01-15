import 'package:get_it/get_it.dart';
import 'package:score/core/constant/app_strings.dart';
import 'package:score/core/network/api_consumer.dart';
import 'package:score/core/network/dio_consumer.dart';
import 'package:score/core/network/network_config.dart';
import 'package:score/feature/home/data/data_source/sports_remote_data_source.dart';
import 'package:score/feature/home/data/repo_impl/sports_repository_impl.dart';
import 'package:score/feature/home/domain/repo/sports_repository.dart';
import 'package:score/feature/home/domain/usecases/get_sports_usecase.dart';
import 'package:score/feature/home/presentation/logic/home_cubit.dart';
import 'package:score/feature/league/data/data_source/leagues_remote_data_source.dart';
import 'package:score/feature/league/data/repo_impl/leagues_repository_impl.dart';
import 'package:score/feature/league/domain/repo/leagues_repository.dart';
import 'package:score/feature/league/domain/usecases/get_league_table_usecase.dart';
import 'package:score/feature/league/domain/usecases/get_leagues_usecase.dart';
import 'package:score/feature/league/presentation/logic/league_table_cubit.dart';
import 'package:score/feature/league/presentation/logic/leagues_cubit.dart';
import 'package:score/feature/sports/data/data_source/matches_remote_data_source.dart';
import 'package:score/feature/sports/data/repo_impl/matches_repository_impl.dart';
import 'package:score/feature/sports/domain/repo/matches_repository.dart';
import 'package:score/feature/sports/domain/usecases/get_match_detail_usecase.dart';
import 'package:score/feature/sports/domain/usecases/get_matches_usecase.dart';
import 'package:score/feature/sports/presentation/logic/match_detail_cubit.dart';
import 'package:score/feature/sports/presentation/logic/matches_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Network
  getIt.registerLazySingleton<NetworkConfig>(
    () => NetworkConfig(
      baseUrl: AppStrings.baseUrl,
      enableLogging: true,
    ),
  );

  getIt.registerLazySingleton<ApiConsumer>(
    () => DioConsumer(config: getIt<NetworkConfig>()),
  );

  // Data Sources
  getIt.registerLazySingleton<SportsRemoteDataSource>(
    () => SportsRemoteDataSourceImpl(
      apiConsumer: getIt<ApiConsumer>(),
    ),
  );

  getIt.registerLazySingleton<MatchesRemoteDataSource>(
    () => MatchesRemoteDataSourceImpl(
      apiConsumer: getIt<ApiConsumer>(),
    ),
  );

  getIt.registerLazySingleton<LeaguesRemoteDataSource>(
    () => LeaguesRemoteDataSourceImpl(
      apiConsumer: getIt<ApiConsumer>(),
    ),
  );

  // Repositories
  getIt.registerLazySingleton<SportsRepository>(
    () => SportsRepositoryImpl(
      remoteDataSource: getIt<SportsRemoteDataSource>(),
    ),
  );

  getIt.registerLazySingleton<MatchesRepository>(
    () => MatchesRepositoryImpl(
      remoteDataSource: getIt<MatchesRemoteDataSource>(),
    ),
  );

  getIt.registerLazySingleton<LeaguesRepository>(
    () => LeaguesRepositoryImpl(
      remoteDataSource: getIt<LeaguesRemoteDataSource>(),
    ),
  );

  // Use Cases
  getIt.registerLazySingleton<GetSportsUseCase>(
    () => GetSportsUseCase(
      sportsRepository: getIt<SportsRepository>(),
    ),
  );

  getIt.registerLazySingleton<GetMatchesUseCase>(
    () => GetMatchesUseCase(
      matchesRepository: getIt<MatchesRepository>(),
    ),
  );

  getIt.registerLazySingleton<GetMatchDetailUseCase>(
    () => GetMatchDetailUseCase(
      matchesRepository: getIt<MatchesRepository>(),
    ),
  );

  getIt.registerLazySingleton<GetLeaguesUseCase>(
    () => GetLeaguesUseCase(
      leaguesRepository: getIt<LeaguesRepository>(),
    ),
  );

  getIt.registerLazySingleton<GetLeagueTableUseCase>(
    () => GetLeagueTableUseCase(
      leaguesRepository: getIt<LeaguesRepository>(),
    ),
  );

  // Cubits
  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(
      getSportsUseCase: getIt<GetSportsUseCase>(),
    ),
  );

  getIt.registerFactoryParam<MatchesCubit, String, void>(
    (category, _) => MatchesCubit(
      getMatchesUseCase: getIt<GetMatchesUseCase>(),
      category: category,
    ),
  );

  getIt.registerFactoryParam<MatchDetailCubit, String, String>(
    (category, matchId) => MatchDetailCubit(
      getMatchDetailUseCase: getIt<GetMatchDetailUseCase>(),
      category: category,
      matchId: matchId,
    ),
  );

  getIt.registerFactory<LeaguesCubit>(
    () => LeaguesCubit(
      getLeaguesUseCase: getIt<GetLeaguesUseCase>(),
    ),
  );

  getIt.registerFactoryParam<LeagueTableCubit, String, void>(
    (leagueId, _) => LeagueTableCubit(
      getLeagueTableUseCase: getIt<GetLeagueTableUseCase>(),
      leagueId: leagueId,
    ),
  );
}

