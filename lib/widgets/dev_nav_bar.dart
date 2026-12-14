import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/data/resume_data.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';
import 'package:adarsh_portfolio/utils/link_helper.dart';

class NavDestination {
  const NavDestination({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;
}

class DevNavBar extends StatelessWidget {
  const DevNavBar({
    super.key,
    required this.onBrandTap,
    required this.destinations,
    required this.activeIndex,
    required this.scrollProgress,
  });

  final VoidCallback onBrandTap;
  final List<NavDestination> destinations;
  final int activeIndex;
  final double scrollProgress;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPad = PortfolioLayout.horizontalPadding(width);
    final isCompact = width < 960;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 2.5,
          width: double.infinity,
          color: PortfolioColors.background,
          alignment: Alignment.centerLeft,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            width: width * scrollProgress.clamp(0.0, 1.0),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  PortfolioColors.primary,
                  PortfolioColors.indigo,
                  PortfolioColors.accent,
                ],
              ),
            ),
          ),
        ),
        ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: PortfolioColors.background.withValues(alpha: 0.78),
                border: const Border(
                  bottom: BorderSide(color: PortfolioColors.border, width: 1),
                ),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: PortfolioLayout.maxWidth,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPad,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        _BrandTag(onTap: onBrandTap),
                        if (!isCompact) ...[
                          const SizedBox(width: 16),
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: PortfolioColors.codeSurface
                                            .withValues(alpha: 0.85),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: PortfolioColors.border,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          for (
                                            int i = 0;
                                            i < destinations.length;
                                            i++
                                          )
                                            _NavLink(
                                              label: destinations[i].label,
                                              selected: i == activeIndex,
                                              onTap: destinations[i].onTap,
                                            ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    _HireMeButton(
                                      onTap: () => LinkHelper.open(
                                        context,
                                        'mailto:${ResumeData.email}',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ] else ...[
                          const Spacer(),
                          IconButton(
                            tooltip: 'Open navigation menu',
                            onPressed: () => _openMobileMenu(context),
                            icon: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: PortfolioColors.surface,
                                borderRadius: BorderRadius.circular(9),
                                border: Border.all(
                                  color: PortfolioColors.borderStrong,
                                ),
                              ),
                              child: const Icon(
                                Icons.menu_rounded,
                                size: 20,
                                color: PortfolioColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _openMobileMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: PortfolioColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        side: BorderSide(color: PortfolioColors.borderStrong),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: PortfolioColors.borderStrong,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                for (int i = 0; i < destinations.length; i++)
                  ListTile(
                    dense: true,
                    selected: i == activeIndex,
                    selectedTileColor: PortfolioColors.primary.withValues(
                      alpha: 0.1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    title: Text(
                      destinations[i].label,
                      style: TextStyle(
                        color: i == activeIndex
                            ? PortfolioColors.primary
                            : PortfolioColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: i == activeIndex
                          ? PortfolioColors.primary
                          : PortfolioColors.textMuted,
                    ),
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      destinations[i].onTap();
                    },
                  ),
                const SizedBox(height: 12),
                _HireMeButton(
                  fullWidth: true,
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    LinkHelper.open(context, 'mailto:${ResumeData.email}');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BrandTag extends StatefulWidget {
  const _BrandTag({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_BrandTag> createState() => _BrandTagState();
}

class _BrandTagState extends State<_BrandTag> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color: PortfolioColors.codeSurface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _hovered
                  ? PortfolioColors.primary
                  : PortfolioColors.borderStrong,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: PortfolioColors.primary.withValues(alpha: 0.18),
                      blurRadius: 16,
                    ),
                  ]
                : null,
          ),
          child: const Text(
            '<adarsh_c />',
            style: TextStyle(
              color: PortfolioColors.primary,
              fontFamily: 'monospace',
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = widget.selected || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: widget.selected
                ? PortfolioColors.primary.withValues(alpha: 0.16)
                : (_hovered
                      ? PortfolioColors.surfaceElevated
                      : Colors.transparent),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              color: highlighted
                  ? PortfolioColors.primary
                  : PortfolioColors.textSecondary,
              fontSize: 13,
              fontWeight: widget.selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _HireMeButton extends StatefulWidget {
  const _HireMeButton({required this.onTap, this.fullWidth = false});

  final VoidCallback onTap;
  final bool fullWidth;

  @override
  State<_HireMeButton> createState() => _HireMeButtonState();
}

class _HireMeButtonState extends State<_HireMeButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: widget.fullWidth ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            gradient: PortfolioColors.brandGradient,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: PortfolioColors.primary.withValues(
                  alpha: _hovered ? 0.38 : 0.2,
                ),
                blurRadius: _hovered ? 20 : 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: widget.fullWidth
                ? MainAxisSize.max
                : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.mail_outline_rounded,
                size: 16,
                color: PortfolioColors.background,
              ),
              const SizedBox(width: 7),
              const Text(
                'Hire Me',
                style: TextStyle(
                  color: PortfolioColors.background,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              AnimatedPadding(
                duration: const Duration(milliseconds: 160),
                padding: EdgeInsets.only(left: _hovered ? 6 : 3),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 14,
                  color: PortfolioColors.background,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
