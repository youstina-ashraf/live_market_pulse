import 'package:get_it/get_it.dart';

import '../../features/market/data/datasources/market_remote_datasource.dart';
import '../../features/market/data/datasources/market_socket_datasource.dart';
import '../../features/market/data/repositories/market_repository_impl.dart';
import '../../features/market/domain/repositories/market_repository.dart';
import '../../features/market/domain/usecases/get_initial_markets.dart';
import '../../features/market/domain/usecases/watch_market_ticks.dart';
import '../network/dio_client.dart';

/// Global Service Locator instance shared across the application.
final GetIt sl = GetIt.instance;

/// Initializes all core services and feature dependency graphs.
///
/// Must be awaited in `main()` before `runApp(...)`.
Future<void> init({String baseUrl = ''}) async {
  // ===========================================================================
  // Features
  // ===========================================================================

  // Feature: Market
  if (!sl.isRegistered<MarketRepository>()) {
    // UseCases
    sl.registerLazySingleton(() => GetInitialMarkets(sl()));
    sl.registerLazySingleton(() => WatchMarketTicks(sl()));

    // Repository
    sl.registerLazySingleton<MarketRepository>(
      () => MarketRepositoryImpl(remoteDataSource: sl(), socketDataSource: sl()),
    );

    // DataSources
    sl.registerLazySingleton<MarketRemoteDataSource>(
      () => MarketRemoteDataSourceImpl(sl()),
    );
    sl.registerLazySingleton<MarketSocketDataSource>(
      () => MarketSocketDataSourceImpl(),
    );
  }

  // ===========================================================================
  // Core
  // ===========================================================================
  if (!sl.isRegistered<DioClient>()) {
    sl.registerLazySingleton<DioClient>(() => DioClient(baseUrl: baseUrl));
  }

  // ===========================================================================
  // External
  // ===========================================================================
}
