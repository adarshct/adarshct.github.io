import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';

class DeveloperBackground extends StatelessWidget {
  const DeveloperBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: CustomPaint(painter: _GridGlowPainter()),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _GridGlowPainter extends CustomPainter {
  const _GridGlowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final topGlow = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.75, -0.75),
        radius: 0.9,
        colors: [
          PortfolioColors.primary.withValues(alpha: 0.11),
          PortfolioColors.primary.withValues(alpha: 0.0),
        ],
      ).createShader(Offset.zero & size);

    final bottomGlow = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.85, 0.35),
        radius: 0.85,
        colors: [
          PortfolioColors.accent.withValues(alpha: 0.07),
          PortfolioColors.accent.withValues(alpha: 0.0),
        ],
      ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, topGlow);
    canvas.drawRect(Offset.zero & size, bottomGlow);

    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.028)
      ..strokeWidth = 1;

    const spacing = 48.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
