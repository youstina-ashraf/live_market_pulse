class MarketEndpoints {
  MarketEndpoints._();

  static const symbols = [
    'BTCUSDT',
    'ETHUSDT',
    'BNBUSDT',
    'SOLUSDT',
    'XRPUSDT',
    'ADAUSDT',
    'DOGEUSDT',
    'LINKUSDT',
  ];

  static const ticker24h = 'https://api.binance.com/api/v3/ticker/24hr';

  static String get socketUrl {
    final streams = symbols
        .map((s) => '${s.toLowerCase()}@miniTicker')
        .join('/');
    return 'wss://stream.binance.com:9443/stream?streams=$streams';
  }
}
