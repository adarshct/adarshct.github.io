import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';

class DeveloperBackground extends StatefulWidget {
  const DeveloperBackground({
    super.key,
    required this.scrollOffset,
    required this.child,
  });

  final double scrollOffset;
  final Widget child;

  @override
  State<DeveloperBackground> createState() => _DeveloperBackgroundState();
}

class _DeveloperBackgroundState extends State<DeveloperBackground> {
  Offset? _pointerPosition;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      opaque: false,
      onHover: (event) => setState(() => _pointerPosition = event.localPosition),
      onExit: (_) => setState(() => _pointerPosition = null),
      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _MeshGridPainter(
                    scrollOffset: widget.scrollOffset,
                    pointerPosition: _pointerPosition,
                  ),
                ),
              ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _MeshGridPainter extends CustomPainter {
  const _MeshGridPainter({
    required this.scrollOffset,
    required this.pointerPosition,
  });

  final double scrollOffset;
  final Offset? pointerPosition;

  @override
  void paint(Canvas canvas, Size size) {
    final phase = (scrollOffset * 0.0012).clamp(0.0, 6.28);
    final driftX = math.sin(phase) * 0.14;
    final driftY = math.cos(phase) * 0.10;

    final cyanAurora = Paint()
      ..shader = RadialGradient(
        center: Alignment(0.75 + driftX, -0.78 + driftY),
        radius: 0.95,
        colors: [
          PortfolioColors.primary.withValues(alpha: 0.13),
          PortfolioColors.primary.withValues(alpha: 0.03),
          Colors.transparent,
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(Offset.zero & size);

    final indigoAurora = Paint()
      ..shader = RadialGradient(
        center: Alignment(-0.82 - driftX, -0.15 + driftY),
        radius: 0.9,
        colors: [
          PortfolioColors.indigo.withValues(alpha: 0.11),
          PortfolioColors.indigo.withValues(alpha: 0.02),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Offset.zero & size);

    final emeraldAurora = Paint()
      ..shader = RadialGradient(
        center: Alignment(0.55 - driftX * 0.5, 0.72 - driftY),
        radius: 0.8,
        colors: [
          PortfolioColors.accent.withValues(alpha: 0.08),
          Colors.transparent,
        ],
      ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, cyanAurora);
    canvas.drawRect(Offset.zero & size, indigoAurora);
    canvas.drawRect(Offset.zero & size, emeraldAurora);

    if (pointerPosition != null && size.width > 0 && size.height > 0) {
      final spotlight = Paint()
        ..shader = RadialGradient(
          colors: [
            PortfolioColors.primary.withValues(alpha: 0.085),
            PortfolioColors.indigo.withValues(alpha: 0.03),
            Colors.transparent,
          ],
          stops: const [0.0, 0.45, 1.0],
        ).createShader(
          Rect.fromCircle(center: pointerPosition!, radius: 320),
        );
      canvas.drawCircle(pointerPosition!, 320, spotlight);
    }

    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.024)
      ..strokeWidth = 1;

    const spacing = 52.0;
    final parallaxShift = -(scrollOffset * 0.08) % spacing;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = parallaxShift; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _MeshGridPainter oldDelegate) {
    return oldDelegate.scrollOffset != scrollOffset ||
        oldDelegate.pointerPosition != pointerPosition;
  }
}
