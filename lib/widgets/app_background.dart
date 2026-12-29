import 'dart:ui' show PointMode;

import 'package:flutter/material.dart';

/// A quiet canvas: base colour, a soft wash from the top and a faint dot grid.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // RepaintBoundary stops typing and animations redrawing the grid.
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: CustomPaint(
            painter: _BackgroundPainter(
              base: theme.colorScheme.surface,
              isDark: theme.brightness == Brightness.dark,
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  const _BackgroundPainter({required this.base, required this.isDark});

  final Color base;
  final bool isDark;

  static const _spacing = 24.0;
  static const _washHeight = 360.0;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = base);

    final top = Rect.fromLTWH(0, 0, size.width, _washHeight);
    final wash = isDark ? const Color(0xFF16202C) : const Color(0xFFDCE4EF);
    canvas.drawRect(
      top,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [wash, wash.withValues(alpha: 0)],
        ).createShader(top),
    );

    final dots = <Offset>[
      for (var x = _spacing / 2; x < size.width; x += _spacing)
        for (var y = _spacing / 2; y < size.height; y += _spacing) Offset(x, y),
    ];
    canvas.drawPoints(
      PointMode.points,
      dots,
      Paint()
        ..color = (isDark ? Colors.white : const Color(0xFF13203A))
            .withValues(alpha: 0.04)
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_BackgroundPainter old) =>
      old.base != base || old.isDark != isDark;
}
