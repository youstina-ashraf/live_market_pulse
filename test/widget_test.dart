import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:live_market_pulse/core/theme/app_theme.dart';
import 'package:live_market_pulse/features/market/presentation/cubit/market_cubit.dart';
import 'package:live_market_pulse/features/market/presentation/cubit/market_state.dart';
import 'package:live_market_pulse/features/market/presentation/pages/market_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class FakeMarketCubit extends MockCubit<MarketState> implements MarketCubit {}

void main() {
  testWidgets('shows error message and retry button', (tester) async {
    final cubit = FakeMarketCubit();
    when(() => cubit.state).thenReturn(
      const MarketState(status: MarketStatus.error, errorMessage: 'boom'),
    );
    when(cubit.retry).thenAnswer((_) async {});

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: BlocProvider<MarketCubit>.value(
          value: cubit,
          child: const MarketPage(),
        ),
      ),
    );

    expect(find.text('boom'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    verify(cubit.retry).called(1);
  });
}
