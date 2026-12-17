import 'dart:async';

import 'package:live_market_pulse/core/theme/app_theme.dart';
import 'package:live_market_pulse/features/market/domain/entities/market_asset.dart';
import 'package:material_ui/material_ui.dart';

class MarketAssetCard extends StatefulWidget {
  const MarketAssetCard({super.key, required this.asset});

  final MarketAsset asset;

  @override
  State<MarketAssetCard> createState() => _MarketAssetCardState();
}

class _MarketAssetCardState extends State<MarketAssetCard> {
  Color? _flash;
  Timer? _timer;

  @override
  void didUpdateWidget(MarketAssetCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.asset.price == widget.asset.price) return;
    final colors = Theme.of(context).extension<MarketColors>()!;
    final up = widget.asset.price > oldWidget.asset.price;
    _flash = (up ? colors.positive : colors.negative).withValues(alpha: 0.2);
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 500), () {
      setState(() => _flash = null);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.asset;
    final theme = Theme.of(context);
    final colors = theme.extension<MarketColors>()!;
    final color = a.changePercent >= 0 ? colors.positive : colors.negative;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _flash ?? theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(a.symbol, style: theme.textTheme.titleMedium),
          Text('\$${a.price}', style: theme.textTheme.headlineSmall),
          Text(
            '${a.changePercent.toStringAsFixed(2)}%',
            style: TextStyle(color: color),
          ),
          Text(
            'H: ${a.high}  L: ${a.low}  Vol: ${a.volume.toStringAsFixed(0)}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
