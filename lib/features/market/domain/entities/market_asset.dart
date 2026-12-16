import 'package:equatable/equatable.dart';

enum PriceDirection { up, down, neutral }

class MarketAsset extends Equatable {
  const MarketAsset({
    required this.symbol,
    required this.price,
    required this.changePercent,
    required this.high,
    required this.low,
    required this.volume,
    this.direction = PriceDirection.neutral,
  });

  final String symbol;
  final double price;
  final double changePercent;
  final double high;
  final double low;
  final double volume;
  final PriceDirection direction;

  MarketAsset copyWith({
    double? price,
    double? changePercent,
    double? high,
    double? low,
    double? volume,
    PriceDirection? direction,
  }) {
    return MarketAsset(
      symbol: symbol,
      price: price ?? this.price,
      changePercent: changePercent ?? this.changePercent,
      high: high ?? this.high,
      low: low ?? this.low,
      volume: volume ?? this.volume,
      direction: direction ?? this.direction,
    );
  }

  @override
  List<Object?> get props => [
    symbol,
    price,
    changePercent,
    high,
    low,
    volume,
    direction,
  ];
}
