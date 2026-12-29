import 'package:flutter/material.dart';

import '../logic/unit_converter.dart';

class UnitPicker extends StatelessWidget {
  const UnitPicker({
    super.key,
    required this.units,
    required this.selected,
    required this.onChanged,
  });

  final List<Unit> units;
  final Unit selected;
  final ValueChanged<Unit> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<Unit>(
      showSelectedIcon: false,
      expandedInsets: EdgeInsets.zero,
      segments: [
        for (final unit in units)
          ButtonSegment(
            value: unit,
            label: Text(unit.symbol),
            tooltip: unit.label,
          ),
      ],
      selected: {selected},
      onSelectionChanged: (set) => onChanged(set.first),
    );
  }
}
