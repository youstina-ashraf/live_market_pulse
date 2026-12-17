import 'package:equatable/equatable.dart';
import 'package:live_market_pulse/features/market/domain/entities/market_asset.dart';

enum MarketStatus { initial, loading, loaded, error }

enum ConnectionStatus { connecting, live, reconnecting, disconnected }

class MarketState extends Equatable {
  const MarketState({
    this.status = MarketStatus.initial,
    this.connection = ConnectionStatus.disconnected,
    this.assets = const [],
    this.query = '',
    this.errorMessage = '',
  });

  final MarketStatus status;
  final ConnectionStatus connection;
  final List<MarketAsset> assets;
  final String query;
  final String errorMessage;

  List<MarketAsset> get filteredAssets {
    final q = query.trim().toUpperCase();
    return assets.where((a) => a.symbol.contains(q)).toList();
  }

  MarketState copyWith({
    MarketStatus? status,
    ConnectionStatus? connection,
    List<MarketAsset>? assets,
    String? query,
    String? errorMessage,
  }) {
    return MarketState(
      status: status ?? this.status,
      connection: connection ?? this.connection,
      assets: assets ?? this.assets,
      query: query ?? this.query,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, connection, assets, query, errorMessage];
}
