import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:live_market_pulse/core/error/failures.dart';
import 'package:live_market_pulse/core/usecases/usecase.dart';
import 'package:live_market_pulse/features/market/domain/usecases/get_initial_markets.dart';
import 'package:live_market_pulse/features/market/domain/usecases/watch_market_ticks.dart';
import 'package:live_market_pulse/features/market/presentation/cubit/market_cubit.dart';
import 'package:live_market_pulse/features/market/presentation/cubit/market_state.dart';
import 'package:mocktail/mocktail.dart';

class MockGet extends Mock implements GetInitialMarkets {}

class MockWatch extends Mock implements WatchMarketTicks {}

void main() {
  final get = MockGet();
  final watch = MockWatch();

  setUpAll(() => registerFallbackValue(const NoParams()));

  blocTest<MarketCubit, MarketState>(
    'emits loading then error when REST fails',
    build: () {
      when(() => get(any()))
          .thenAnswer((_) async => const Left(ServerFailure('boom')));
      return MarketCubit(getInitialMarkets: get, watchMarketTicks: watch);
    },
    act: (cubit) => cubit.start(),
    expect: () => const [
      MarketState(
        status: MarketStatus.loading,
        connection: ConnectionStatus.connecting,
      ),
      MarketState(status: MarketStatus.error, errorMessage: 'boom'),
    ],
  );
}
