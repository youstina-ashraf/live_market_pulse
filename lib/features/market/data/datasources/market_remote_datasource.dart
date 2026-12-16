import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:live_market_pulse/core/error/exceptions.dart';
import 'package:live_market_pulse/core/network/dio_client.dart';
import 'package:live_market_pulse/features/market/data/datasources/market_endpoints.dart';
import 'package:live_market_pulse/features/market/data/models/market_asset_model.dart';

abstract class MarketRemoteDataSource {
  Future<List<MarketAssetModel>> getInitialMarkets();
}

class MarketRemoteDataSourceImpl implements MarketRemoteDataSource {
  MarketRemoteDataSourceImpl(this.client);

  final DioClient client;

  @override
  Future<List<MarketAssetModel>> getInitialMarkets() async {
    try {
      final response = await client.get<List<dynamic>>(
        MarketEndpoints.ticker24h,
        queryParameters: {'symbols': jsonEncode(MarketEndpoints.symbols)},
      );
      final assets = response.data!
          .map(
            (e) => MarketAssetModel.fromRestJson(e as Map<String, dynamic>),
          )
          .toList();
      assets.sort(
        (a, b) => MarketEndpoints.symbols
            .indexOf(a.symbol)
            .compareTo(MarketEndpoints.symbols.indexOf(b.symbol)),
      );
      return assets;
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Server error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}