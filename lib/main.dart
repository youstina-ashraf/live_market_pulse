import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_market_pulse/core/di/injection_container.dart' as di;
import 'package:live_market_pulse/core/theme/app_theme.dart';
import 'package:live_market_pulse/features/market/presentation/cubit/market_cubit.dart';
import 'package:live_market_pulse/features/market/presentation/pages/market_page.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(
    MaterialApp(
      title: 'Live Market Pulse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: BlocProvider(
        create: (_) => di.sl<MarketCubit>()..start(),
        child: const MarketPage(),
      ),
    ),
  );
}
