import 'package:flutter/material.dart';

import '../logic/cgpa.dart';
import '../theme/app_theme.dart';
import 'instrument_panel.dart';

class GpaSummary extends StatelessWidget {
  const GpaSummary({
    super.key,
    required this.summary,
    required this.courseCount,
  });

  final CgpaSummary summary;
  final int courseCount;

  @override
  Widget build(BuildContext context) {
    const muted = TextStyle(color: AppTheme.onInkMuted);
    const figures = TextStyle(
      color: Colors.white,
      fontSize: 24,
      fontWeight: FontWeight.w600,
      fontFeatures: AppTheme.tabular,
    );

    Widget stat(String label, int value) => Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$value', style: figures),
              Text(label, style: muted),
            ],
          ),
        );

    return InstrumentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Cumulative GPA', style: muted),
          TweenAnimationBuilder<double>(
            tween: Tween(end: summary.gpa),
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOut,
            builder: (context, gpa, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  gpa.toStringAsFixed(2),
                  key: const Key('gpa'),
                  style: const TextStyle(
                    color: AppTheme.amber,
                    fontSize: 72,
                    height: 1.1,
                    fontWeight: FontWeight.w800,
                    fontFeatures: AppTheme.tabular,
                  ),
                ),
                LinearProgressIndicator(
                  value: gpa / 5,
                  minHeight: 6,
                  color: AppTheme.amber,
                  backgroundColor: Colors.white12,
                  semanticsLabel: 'GPA out of 5',
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 16,
            children: [
              Text(
                standingFor(summary),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text('out of 5.00', style: muted),
            ],
          ),
          const Divider(height: 32, color: Colors.white24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              stat('Courses', courseCount),
              stat('Credit units', summary.units),
              stat('Grade points', summary.points),
            ],
          ),
        ],
      ),
    );
  }
}
