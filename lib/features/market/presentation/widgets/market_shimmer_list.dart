import 'package:material_ui/material_ui.dart';

class MarketShimmerList extends StatefulWidget {
  const MarketShimmerList({super.key});

  @override
  State<MarketShimmerList> createState() => _MarketShimmerListState();
}

class _MarketShimmerListState extends State<MarketShimmerList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
    lowerBound: 0.3,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: ListView.builder(
        itemCount: 8,
        itemBuilder: (context, index) => Container(
          height: 120,
          margin: const EdgeInsets.all(8),
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
        ),
      ),
    );
  }
}
