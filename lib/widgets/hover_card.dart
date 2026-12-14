import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';

class HoverCard extends StatefulWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = 16,
    this.backgroundColor = PortfolioColors.surface,
    this.hoverBackgroundColor = PortfolioColors.surfaceElevated,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color backgroundColor;
  final Color hoverBackgroundColor;
  final VoidCallback? onTap;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final borderColor = _hovered
        ? PortfolioColors.primary.withValues(alpha: 0.55)
        : PortfolioColors.border;

    final content = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: widget.padding,
      transform: _hovered
          ? Matrix4.translationValues(0, -2, 0)
          : Matrix4.identity(),
      decoration: BoxDecoration(
        color: _hovered ? widget.hoverBackgroundColor : widget.backgroundColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: _hovered
                ? PortfolioColors.primary.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.24),
            blurRadius: _hovered ? 26 : 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: widget.child,
    );

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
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
