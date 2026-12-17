import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:live_market_pulse/core/error/exceptions.dart';
import 'package:live_market_pulse/core/error/failures.dart';
import 'package:live_market_pulse/features/market/data/datasources/market_remote_datasource.dart';
import 'package:live_market_pulse/features/market/data/datasources/market_socket_datasource.dart';
import 'package:live_market_pulse/features/market/data/repositories/market_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

class MockRemote extends Mock implements MarketRemoteDataSource {}

class MockSocket extends Mock implements MarketSocketDataSource {}

void main() {
  test('returns ServerFailure when REST throws', () async {
    final remote = MockRemote();
    final repository = MarketRepositoryImpl(
      remoteDataSource: remote,
      socketDataSource: MockSocket(),
    );
    when(remote.getInitialMarkets)
        .thenThrow(const ServerException(message: 'boom'));

    final result = await repository.getInitialMarkets();

    expect(result, const Left(ServerFailure('boom')));
  });
}
