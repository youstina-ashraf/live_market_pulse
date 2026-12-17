import 'dart:async';
import 'dart:convert';

import 'package:live_market_pulse/core/error/exceptions.dart';
import 'package:live_market_pulse/features/market/data/datasources/market_endpoints.dart';
import 'package:live_market_pulse/features/market/data/models/market_asset_model.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

abstract class MarketSocketDataSource {
  Stream<MarketAssetModel> watchTicks();
}

class MarketSocketDataSourceImpl implements MarketSocketDataSource {
  MarketSocketDataSourceImpl({WebSocketChannel Function(Uri)? connector})
    : _connector = connector ?? WebSocketChannel.connect;

  final WebSocketChannel Function(Uri) _connector;

  static const _delays = [1, 2, 4, 8, 15];

  @override
  Stream<MarketAssetModel> watchTicks() {
    late final StreamController<MarketAssetModel> controller;
    WebSocketChannel? channel;
    StreamSubscription<dynamic>? subscription;
    Timer? timer;
    var attempt = 0;
    var cancelled = false;
    late Future<void> Function() connect;

    void reconnect(Object error) {
      if (cancelled) return;
      controller.addError(RealtimeException(message: error.toString()));
      subscription?.cancel();
      channel?.sink.close();
      final seconds = _delays[attempt.clamp(0, _delays.length - 1)];
      attempt++;
      timer?.cancel();
      timer = Timer(Duration(seconds: seconds), connect);
    }

    connect = () async {
      if (cancelled) return;
      try {
        final current = _connector(Uri.parse(MarketEndpoints.socketUrl));
        channel = current;
        await current.ready;
        if (cancelled) {
          current.sink.close();
          return;
        }
        subscription = current.stream.listen(
          (message) {
            try {
              final json = jsonDecode(message as String);
              final data = json['data'] as Map<String, dynamic>;
              controller.add(MarketAssetModel.fromMiniTickerJson(data));
              attempt = 0;
            } catch (e) {
              controller.addError(RealtimeException(message: e.toString()));
            }
          },
          onError: (Object e) => reconnect(e),
          onDone: () => reconnect('Connection closed'),
          cancelOnError: true,
        );
      } catch (e) {
        reconnect(e);
      }
    };

    controller = StreamController<MarketAssetModel>(
      onListen: () => connect(),
      onCancel: () async {
        cancelled = true;
        timer?.cancel();
        await subscription?.cancel();
        channel?.sink.close();
      },
    );

    return controller.stream;
  }
}
