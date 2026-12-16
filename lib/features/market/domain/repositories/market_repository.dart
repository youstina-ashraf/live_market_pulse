import 'package:dartz/dartz.dart';
import 'package:live_market_pulse/core/error/failures.dart';
import 'package:live_market_pulse/features/market/domain/entities/market_asset.dart';

abstract class MarketRepository {
  Future<Either<Failure, List<MarketAsset>>> getInitialMarkets();
  Stream<Either<Failure, MarketAsset>> watchMarketTicks();
}
