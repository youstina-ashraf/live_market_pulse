import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_market_pulse/core/usecases/usecase.dart';
import 'package:live_market_pulse/features/market/domain/entities/market_asset.dart';
import 'package:live_market_pulse/features/market/domain/usecases/get_initial_markets.dart';
import 'package:live_market_pulse/features/market/domain/usecases/watch_market_ticks.dart';
import 'package:live_market_pulse/features/market/presentation/cubit/market_state.dart';

class MarketCubit extends Cubit<MarketState> {
  MarketCubit({required this.getInitialMarkets, required this.watchMarketTicks})
    : super(const MarketState());

  final GetInitialMarkets getInitialMarkets;
  final WatchMarketTicks watchMarketTicks;
  StreamSubscription<dynamic>? _subscription;

  Future<void> start() async {
    await _subscription?.cancel();
    emit(
      state.copyWith(
        status: MarketStatus.loading,
        connection: ConnectionStatus.connecting,
      ),
    );

    final result = await getInitialMarkets(const NoParams());
    if (isClosed) return;

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: MarketStatus.error,
          connection: ConnectionStatus.disconnected,
          errorMessage: failure.message,
        ),
      ),
      (assets) {
        emit(state.copyWith(status: MarketStatus.loaded, assets: assets));
        _listen();
      },
    );
  }

  void _listen() {
    _subscription = watchMarketTicks(const NoParams()).listen((result) {
      result.fold(
        (_) => emit(state.copyWith(connection: ConnectionStatus.reconnecting)),
        _update,
      );
    });
  }

  void _update(MarketAsset tick) {
    final assets = state.assets.map((old) {
      if (old.symbol != tick.symbol) return old;
      final direction = tick.price > old.price
          ? PriceDirection.up
          : tick.price < old.price
          ? PriceDirection.down
          : PriceDirection.neutral;
      return tick.copyWith(direction: direction);
    }).toList();

    emit(state.copyWith(assets: assets, connection: ConnectionStatus.live));
  }

  void search(String query) => emit(state.copyWith(query: query));

  Future<void> retry() => start();

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
