import 'package:live_market_pulse/core/theme/app_theme.dart';
import 'package:live_market_pulse/features/market/presentation/cubit/market_state.dart';
import 'package:material_ui/material_ui.dart';

class ConnectionStatusBadge extends StatefulWidget {
  const ConnectionStatusBadge({super.key, required this.status});

  final ConnectionStatus status;

  @override
  State<ConnectionStatusBadge> createState() => _ConnectionStatusBadgeState();
}

class _ConnectionStatusBadgeState extends State<ConnectionStatusBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
    value: 1,
  );

  @override
  void initState() {
    super.initState();
    _animate();
  }

  @override
  void didUpdateWidget(ConnectionStatusBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.status != widget.status) _animate();
  }

  void _animate() {
    final pulse =
        widget.status == ConnectionStatus.live ||
        widget.status == ConnectionStatus.reconnecting;
    if (pulse) {
      _controller.repeat(min: 0.3, max: 1, reverse: true);
    } else {
      _controller.stop();
      _controller.value = 1;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<MarketColors>()!;
    final (label, color) = switch (widget.status) {
      ConnectionStatus.live => ('Live', colors.positive),
      ConnectionStatus.connecting => ('Connecting', Colors.grey),
      ConnectionStatus.reconnecting => ('Reconnecting', colors.reconnecting),
      ConnectionStatus.disconnected => ('Offline', colors.negative),
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FadeTransition(
          opacity: _controller,
          child: Icon(Icons.circle, size: 10, color: color),
        ),
        const SizedBox(width: 6),
        Text(label, style: TextStyle(color: color)),
      ],
    );
  }
}
