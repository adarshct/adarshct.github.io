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
  });

  final VoidCallback onBrandTap;
  final List<NavDestination> destinations;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPad = PortfolioLayout.horizontalPadding(width);
    final isCompact = width < 960;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: PortfolioColors.background.withValues(alpha: 0.92),
        border: const Border(
          bottom: BorderSide(color: PortfolioColors.border, width: 1),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: PortfolioLayout.maxWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPad,
              vertical: 14,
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
                            for (final item in destinations) ...[
                              _NavLink(label: item.label, onTap: item.onTap),
                              const SizedBox(width: 4),
                            ],
                            const SizedBox(width: 8),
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
                    icon: const Icon(
                      Icons.menu_rounded,
                      color: PortfolioColors.textPrimary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openMobileMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: PortfolioColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        side: BorderSide(color: PortfolioColors.border),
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
                for (final item in destinations)
                  ListTile(
                    dense: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    title: Text(
                      item.label,
                      style: const TextStyle(
                        color: PortfolioColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: PortfolioColors.textMuted,
                    ),
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      item.onTap();
                    },
                  ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    LinkHelper.open(context, 'mailto:${ResumeData.email}');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: PortfolioColors.primary,
                    foregroundColor: PortfolioColors.background,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.mail_outline_rounded, size: 18),
                  label: const Text(
                    'Email Adarsh',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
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
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: PortfolioColors.codeSurface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _hovered
                  ? PortfolioColors.primary
                  : PortfolioColors.borderStrong,
            ),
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
  const _NavLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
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
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: _hovered
                ? PortfolioColors.surfaceElevated
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              color: _hovered
                  ? PortfolioColors.primary
                  : PortfolioColors.textSecondary,
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _HireMeButton extends StatelessWidget {
  const _HireMeButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: PortfolioColors.primary,
        foregroundColor: PortfolioColors.background,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      icon: const Icon(Icons.mail_outline_rounded, size: 17),
      label: const Text(
        'Hire Me',
        style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
      ),
    );
  }
}
