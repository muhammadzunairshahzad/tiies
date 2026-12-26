import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// Every time this widget rebuilds it draws a NEW random border colour and
/// bumps a counter. Rebuilds stop being an abstract idea you argue about and
/// become a flashing border you can point at.
///
/// Wrap anything in it:
///   RebuildCounter(label: 'watch', child: Text('$count'))
class RebuildCounter extends StatefulWidget {
  static final Map<String, int> buildCounts = {};

  final String label;
  final Widget child;
  const RebuildCounter({super.key, required this.label, required this.child});

  @override
  State<RebuildCounter> createState() => _RebuildCounterState();
}

class _RebuildCounterState extends State<RebuildCounter> {
  int _builds = 0;

  @override
  Widget build(BuildContext context) {
    _builds++;
    RebuildCounter.buildCounts[widget.label] = _builds;

    /// A new colour on every build. If the border never changes colour,
    /// the widget never rebuilt — which is usually what we want.
    final colour =
        Colors.primaries[Random().nextInt(Colors.primaries.length)].shade700;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: colour, width: 3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  widget.label,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colour,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: colour,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'builds: $_builds',
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          widget.child,
        ],
      ),
    );
  }
}
