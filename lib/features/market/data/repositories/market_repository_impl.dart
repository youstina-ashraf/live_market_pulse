import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:live_market_pulse/core/error/exceptions.dart';
import 'package:live_market_pulse/core/error/failures.dart';
import 'package:live_market_pulse/features/market/data/datasources/market_remote_datasource.dart';
import 'package:live_market_pulse/features/market/data/datasources/market_socket_datasource.dart';
import 'package:live_market_pulse/features/market/data/models/market_asset_model.dart';
import 'package:live_market_pulse/features/market/domain/entities/market_asset.dart';
import 'package:live_market_pulse/features/market/domain/repositories/market_repository.dart';

class MarketRepositoryImpl implements MarketRepository {
  MarketRepositoryImpl({
    required this.remoteDataSource,
    required this.socketDataSource,
  });

  final MarketRemoteDataSource remoteDataSource;
  final MarketSocketDataSource socketDataSource;

  @override
  Future<Either<Failure, List<MarketAsset>>> getInitialMarkets() async {
    try {
      final models = await remoteDataSource.getInitialMarkets();
      return Right(models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    }
  }

  @override
  Stream<Either<Failure, MarketAsset>> watchMarketTicks() {
    return socketDataSource.watchTicks().transform(
      StreamTransformer<
        MarketAssetModel,
        Either<Failure, MarketAsset>
      >.fromHandlers(
        handleData: (model, sink) => sink.add(Right(model.toEntity())),
        handleError: (error, stackTrace, sink) =>
            sink.add(Left(NetworkFailure(error.toString()))),
      ),
    );
  }
}
