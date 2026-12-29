import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'panel.dart';

/// The dark readout that holds each tab's answer.
class InstrumentPanel extends StatelessWidget {
  const InstrumentPanel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final data = AppTheme.instrument(Theme.of(context).brightness);

    return Theme(
      data: data,
      child: Panel(
        color: data.colorScheme.surface,
        padding: const EdgeInsets.all(20),
        child: child,
      ),
    );
  }
}
