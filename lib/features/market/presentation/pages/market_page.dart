import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_market_pulse/core/utils/responsive.dart';
import 'package:live_market_pulse/features/market/presentation/cubit/market_cubit.dart';
import 'package:live_market_pulse/features/market/presentation/cubit/market_state.dart';
import 'package:live_market_pulse/features/market/presentation/widgets/connection_status_badge.dart';
import 'package:live_market_pulse/features/market/presentation/widgets/market_asset_card.dart';
import 'package:live_market_pulse/features/market/presentation/widgets/market_empty_view.dart';
import 'package:live_market_pulse/features/market/presentation/widgets/market_error_view.dart';
import 'package:live_market_pulse/features/market/presentation/widgets/market_shimmer_list.dart';
import 'package:material_ui/material_ui.dart';

class MarketPage extends StatefulWidget {
  const MarketPage({super.key});

  @override
  State<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends State<MarketPage> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Widget _grid(MarketState state, int columns) {
    final assets = state.filteredAssets;
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisExtent: 140,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: assets.length,
      itemBuilder: (context, i) =>
          MarketAssetCard(key: ValueKey(assets[i].symbol), asset: assets[i]),
    );
  }

  Widget _message(String text, String button, VoidCallback onPressed) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          FilledButton(onPressed: onPressed, child: Text(button)),
        ],
      ),
    );
  }

  Widget _body(MarketState state) {
    final cubit = context.read<MarketCubit>();
    if (state.status == MarketStatus.initial ||
        state.status == MarketStatus.loading) {
      return const MarketShimmerList();
    }
    if (state.status == MarketStatus.error) {
      return _message(state.errorMessage, 'Retry', cubit.retry);
    }
    if (state.assets.isEmpty) {
      return _message('No data', 'Refresh', cubit.retry);
    }
    if (state.filteredAssets.isEmpty) {
      return _message('No results', 'Clear Search', () {
        _search.clear();
        cubit.search('');
      });
    }
    return ResponsiveLayout(
      mobile: (context) => _grid(state, 1),
      tablet: (context) => _grid(state, 2),
      desktop: (context) => _grid(state, 3),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketCubit, MarketState>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          title: const Text('Live Market Pulse'),
          actions: [
            Center(child: ConnectionStatusBadge(status: state.connection)),
            IconButton(
              onPressed: context.read<MarketCubit>().retry,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextField(
                controller: _search,
                onChanged: context.read<MarketCubit>().search,
                decoration: const InputDecoration(hintText: 'Search'),
              ),
            ),
            Expanded(child: _body(state)),
          ],
        ),
      ),
    );
  }
}
