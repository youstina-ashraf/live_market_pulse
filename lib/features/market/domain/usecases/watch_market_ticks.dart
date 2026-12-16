import 'package:dartz/dartz.dart';
import 'package:live_market_pulse/core/error/failures.dart';
import 'package:live_market_pulse/core/usecases/usecase.dart';
import 'package:live_market_pulse/features/market/domain/entities/market_asset.dart';
import 'package:live_market_pulse/features/market/domain/repositories/market_repository.dart';

class WatchMarketTicks implements StreamUseCase<MarketAsset, NoParams> {
  WatchMarketTicks(this.repository);

  final MarketRepository repository;

  @override
  Stream<Either<Failure, MarketAsset>> call(NoParams params) {
    return repository.watchMarketTicks();
  }
}
