import 'package:live_market_pulse/features/market/domain/entities/market_asset.dart';

class MarketAssetModel {
  const MarketAssetModel({
    required this.symbol,
    required this.price,
    required this.changePercent,
    required this.high,
    required this.low,
    required this.volume,
  });

  final String symbol;
  final double price;
  final double changePercent;
  final double high;
  final double low;
  final double volume;

  factory MarketAssetModel.fromRestJson(Map<String, dynamic> json) {
    return MarketAssetModel(
      symbol: json['symbol'] as String,
      price: double.parse(json['lastPrice'] as String),
      changePercent: double.parse(json['priceChangePercent'] as String),
      high: double.parse(json['highPrice'] as String),
      low: double.parse(json['lowPrice'] as String),
      volume: double.parse(json['volume'] as String),
    );
  }

  factory MarketAssetModel.fromMiniTickerJson(Map<String, dynamic> json) {
    final close = double.parse(json['c'] as String);
    final open = double.parse(json['o'] as String);

    return MarketAssetModel(
      symbol: json['s'] as String,
      price: close,
      changePercent: open > 0 ? ((close - open) / open) * 100 : 0,
      high: double.parse(json['h'] as String),
      low: double.parse(json['l'] as String),
      volume: double.parse(json['v'] as String),
    );
  }

  MarketAsset toEntity() {
    return MarketAsset(
      symbol: symbol,
      price: price,
      changePercent: changePercent,
      high: high,
      low: low,
      volume: volume,
    );
  }
}
