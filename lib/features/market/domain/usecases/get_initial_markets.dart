import 'package:dartz/dartz.dart';
import 'package:live_market_pulse/core/error/failures.dart';
import 'package:live_market_pulse/core/usecases/usecase.dart';
import 'package:live_market_pulse/features/market/domain/entities/market_asset.dart';
import 'package:live_market_pulse/features/market/domain/repositories/market_repository.dart';

class GetInitialMarkets implements UseCase<List<MarketAsset>, NoParams> {
  GetInitialMarkets(this.repository);

  final MarketRepository repository;

  @override
  Future<Either<Failure, List<MarketAsset>>> call(NoParams params) {
    return repository.getInitialMarkets();
  }
}
