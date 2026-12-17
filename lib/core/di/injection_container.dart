import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/market/data/datasources/market_remote_datasource.dart';
import '../../features/market/data/datasources/market_socket_datasource.dart';
import '../../features/market/data/repositories/market_repository_impl.dart';
import '../../features/market/domain/repositories/market_repository.dart';
import '../../features/market/domain/usecases/get_initial_markets.dart';
import '../../features/market/domain/usecases/watch_market_ticks.dart';
import '../../features/market/presentation/cubit/market_cubit.dart';
import '../network/dio_client.dart';

final GetIt sl = GetIt.instance;

Future<void> init({String baseUrl = ''}) async {
  // Feature: Market
  if (!sl.isRegistered<MarketRepository>()) {
    sl.registerFactory(
      () => MarketCubit(getInitialMarkets: sl(), watchMarketTicks: sl()),
    );
    sl.registerLazySingleton(() => GetInitialMarkets(sl()));
    sl.registerLazySingleton(() => WatchMarketTicks(sl()));
    sl.registerLazySingleton<MarketRepository>(
      () =>
          MarketRepositoryImpl(remoteDataSource: sl(), socketDataSource: sl()),
    );
    sl.registerLazySingleton<MarketRemoteDataSource>(
      () => MarketRemoteDataSourceImpl(sl()),
    );
    sl.registerLazySingleton<MarketSocketDataSource>(
      () => MarketSocketDataSourceImpl(),
    );
  }

  // Core
  if (!sl.isRegistered<DioClient>()) {
    sl.registerLazySingleton<DioClient>(
      () =>
          DioClient(baseUrl: baseUrl)
            ..dio.options.headers.remove(Headers.contentTypeHeader),
    );
  }
}
