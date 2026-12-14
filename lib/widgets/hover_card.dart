import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';

class HoverCard extends StatefulWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = 18,
    this.backgroundColor = PortfolioColors.surface,
    this.hoverBackgroundColor = PortfolioColors.surfaceElevated,
    this.accentColor = PortfolioColors.primary,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color backgroundColor;
  final Color hoverBackgroundColor;
  final Color accentColor;
  final VoidCallback? onTap;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hovered = false;
  Offset? _localPointer;
  Size _cardSize = Size.zero;

  @override
  Widget build(BuildContext context) {
    final borderColor = _hovered
        ? widget.accentColor.withValues(alpha: 0.65)
        : PortfolioColors.border;

    final alignment = _localPointer != null &&
            _cardSize.width > 0 &&
            _cardSize.height > 0
        ? Alignment(
            (_localPointer!.dx / _cardSize.width) * 2 - 1,
            (_localPointer!.dy / _cardSize.height) * 2 - 1,
          )
        : Alignment.topLeft;

    final content = AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      transform: _hovered
          ? (Matrix4.identity()
              ..translateByDouble(0.0, -3.0, 0.0, 1.0)
              ..scaleByDouble(1.006, 1.006, 1.0, 1.0))
          : Matrix4.identity(),
      transformAlignment: Alignment.center,
      decoration: BoxDecoration(
        color: _hovered
            ? widget.hoverBackgroundColor
            : widget.backgroundColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(color: borderColor, width: 1),
        gradient: _hovered
            ? RadialGradient(
                center: alignment,
                radius: 1.15,
                colors: [
                  widget.accentColor.withValues(alpha: 0.11),
                  widget.hoverBackgroundColor.withValues(alpha: 0.96),
                ],
              )
            : LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  widget.backgroundColor.withValues(alpha: 0.96),
                  PortfolioColors.codeSurface.withValues(alpha: 0.95),
                ],
              ),
        boxShadow: [
          BoxShadow(
            color: _hovered
                ? widget.accentColor.withValues(alpha: 0.14)
                : Colors.black.withValues(alpha: 0.35),
            blurRadius: _hovered ? 32 : 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius - 1),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 1.2,
              child: AnimatedOpacity(
                opacity: _hovered ? 1 : 0.32,
                duration: const Duration(milliseconds: 220),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        widget.accentColor.withValues(alpha: 0.8),
                        PortfolioColors.indigo.withValues(alpha: 0.5),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(padding: widget.padding, child: widget.child),
          ],
        ),
      ),
    );

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) => setState(() => _hovered = true),
      onHover: (event) {
        final renderBox = context.findRenderObject() as RenderBox?;
        setState(() {
          _cardSize = renderBox?.size ?? Size.zero;
          _localPointer = event.localPosition;
        });
      },
      onExit: (_) => setState(() {
        _hovered = false;
        _localPointer = null;
      }),
      child: widget.onTap != null
          ? GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onTap,
              child: content,
            )
          : content,
    );
  }
}
