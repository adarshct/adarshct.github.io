import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/data/resume_data.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';
import 'package:adarsh_portfolio/utils/link_helper.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onExploreProjects,
    required this.onContactTap,
  });

  final VoidCallback onExploreProjects;
  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 920;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isWide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 6,
                child: _IntroColumn(
                  onExploreProjects: onExploreProjects,
                  onContactTap: onContactTap,
                ),
              ),
              const SizedBox(width: 40),
              const Expanded(flex: 5, child: _DeveloperTerminalCard()),
            ],
          )
        else ...[
          _IntroColumn(
            onExploreProjects: onExploreProjects,
            onContactTap: onContactTap,
          ),
          const SizedBox(height: 32),
          const _DeveloperTerminalCard(),
        ],
        const SizedBox(height: 36),
        _MetricsStrip(width: width),
      ],
    );
  }
}

class _IntroColumn extends StatelessWidget {
  const _IntroColumn({
    required this.onExploreProjects,
    required this.onContactTap,
  });

  final VoidCallback onExploreProjects;
  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final titleSize = width >= 720 ? 50.0 : 38.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: PortfolioColors.accent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: PortfolioColors.accent.withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: PortfolioColors.accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              const Flexible(
                child: Text(
                  'Open to Flutter Opportunities • Kozhikode, India',
                  style: TextStyle(
                    color: PortfolioColors.accent,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(
          ResumeData.name.toUpperCase(),
          style: TextStyle(
            color: PortfolioColors.textPrimary,
            fontSize: titleSize,
            fontWeight: FontWeight.w700,
            letterSpacing: -1.1,
            height: 1.08,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Text(
              '> ',
              style: TextStyle(
                color: PortfolioColors.primary,
                fontFamily: 'monospace',
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            Flexible(
              child: Text(
                ResumeData.role,
                style: const TextStyle(
                  color: PortfolioColors.primary,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Text(
          ResumeData.summary,
          style: TextStyle(
            color: PortfolioColors.textSecondary,
            fontSize: 15.5,
            height: 1.68,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: onExploreProjects,
              style: ElevatedButton.styleFrom(
                backgroundColor: PortfolioColors.primary,
                foregroundColor: PortfolioColors.background,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.apps_rounded, size: 19),
              label: const Text(
                'Explore Projects',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700),
              ),
            ),
            OutlinedButton.icon(
              onPressed: onContactTap,
              style: OutlinedButton.styleFrom(
                foregroundColor: PortfolioColors.textPrimary,
                side: const BorderSide(color: PortfolioColors.borderStrong),
                backgroundColor: PortfolioColors.surface,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(
                Icons.send_rounded,
                size: 17,
                color: PortfolioColors.primary,
              ),
              label: const Text(
                'Contact Me',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
              ),
            ),
            _SocialButton(
              icon: Icons.code_rounded,
              label: 'GitHub',
              onTap: () => LinkHelper.open(context, ResumeData.githubUrl),
            ),
            _SocialButton(
              icon: Icons.work_outline_rounded,
              label: 'LinkedIn',
              onTap: () => LinkHelper.open(context, ResumeData.linkedInUrl),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 16,
          runSpacing: 10,
          children: [
            _CopyChip(
              icon: Icons.mail_outline_rounded,
              text: ResumeData.email,
              onTap: () => LinkHelper.copy(
                context,
                value: ResumeData.email,
                label: 'Email',
              ),
            ),
            _CopyChip(
              icon: Icons.phone_outlined,
              text: ResumeData.rawPhone,
              onTap: () => LinkHelper.copy(
                context,
                value: ResumeData.rawPhone,
                label: 'Phone',
              ),
            ),
            const _InfoChip(
              icon: Icons.location_on_outlined,
              text: ResumeData.location,
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: PortfolioColors.textSecondary,
        side: const BorderSide(color: PortfolioColors.border),
        backgroundColor: PortfolioColors.codeSurface,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: Icon(icon, size: 17, color: PortfolioColors.primary),
      label: Text(
        label,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _CopyChip extends StatefulWidget {
  const _CopyChip({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  final IconData icon;
  final String text;
  final VoidCallback onTap;

  @override
  State<_CopyChip> createState() => _CopyChipState();
}

class _CopyChipState extends State<_CopyChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.icon,
              size: 15,
              color: _hovered
                  ? PortfolioColors.primary
                  : PortfolioColors.textMuted,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                widget.text,
                style: TextStyle(
                  color: _hovered
                      ? PortfolioColors.primary
                      : PortfolioColors.textMuted,
                  fontSize: 13.5,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.copy_rounded,
              size: 12.5,
              color: _hovered
                  ? PortfolioColors.primary
                  : PortfolioColors.textMuted.withValues(alpha: 0.7),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: PortfolioColors.textMuted),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(
              color: PortfolioColors.textMuted,
              fontSize: 13.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _DeveloperTerminalCard extends StatelessWidget {
  const _DeveloperTerminalCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PortfolioColors.codeSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: PortfolioColors.borderStrong),
        boxShadow: [
          BoxShadow(
            color: PortfolioColors.primary.withValues(alpha: 0.08),
            blurRadius: 34,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: PortfolioColors.surface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(17)),
              border: Border(
                bottom: BorderSide(color: PortfolioColors.border),
              ),
            ),
            child: Row(
              children: [
                _dot(const Color(0xFFEF4444)),
                const SizedBox(width: 7),
                _dot(const Color(0xFFF59E0B)),
                const SizedBox(width: 7),
                _dot(const Color(0xFF10B981)),
                const SizedBox(width: 14),
                const Expanded(
                  child: Text(
                    'adarsh_profile.dart',
                    style: TextStyle(
                      color: PortfolioColors.textMuted,
                      fontFamily: 'monospace',
                      fontSize: 12.5,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: PortfolioColors.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'DART 3',
                    style: TextStyle(
                      color: PortfolioColors.primary,
                      fontFamily: 'monospace',
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SelectableText.rich(
              TextSpan(
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 13,
                  height: 1.65,
                  color: PortfolioColors.textSecondary,
                ),
                children: [
                  _kw('const '),
                  _type('FlutterDeveloper '),
                  _plain('adarsh = '),
                  _type('FlutterDeveloper'),
                  _plain('(\n'),
                  _prop('  name: '),
                  _str("'Adarsh C'"),
                  _plain(',\n'),
                  _prop('  role: '),
                  _str("'Flutter Developer'"),
                  _plain(',\n'),
                  _prop('  experience: '),
                  _str("'2+ years'"),
                  _plain(',\n'),
                  _prop('  company: '),
                  _str("'Tequevia Technologies'"),
                  _plain(',\n'),
                  _prop('  stateManagement: '),
                  _plain('['),
                  _str("'BLoC'"),
                  _plain(', '),
                  _str("'Cubit'"),
                  _plain(', '),
                  _str("'GetX'"),
                  _plain('],\n'),
                  _prop('  architecture: '),
                  _plain('['),
                  _str("'Clean Architecture'"),
                  _plain(', '),
                  _str("'MVC'"),
                  _plain('],\n'),
                  _prop('  integrations: '),
                  _plain('[\n'),
                  _plain('    '),
                  _str("'Cashfree'"),
                  _plain(', '),
                  _str("'Razorpay'"),
                  _plain(', '),
                  _str("'Google Maps'"),
                  _plain(',\n'),
                  _plain('    '),
                  _str("'WebSocket / MQTT'"),
                  _plain(', '),
                  _str("'Firebase'"),
                  _plain(', '),
                  _str("'QR & Thermal Print'"),
                  _plain(',\n'),
                  _plain('  ],\n'),
                  _prop('  languages: '),
                  _plain('['),
                  _str("'Malayalam'"),
                  _plain(', '),
                  _str("'English'"),
                  _plain(', '),
                  _str("'Tamil'"),
                  _plain('],\n'),
                  _prop('  openToCollaborate: '),
                  _kw('true'),
                  _plain(',\n'),
                  _plain(');'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _dot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  static TextSpan _kw(String t) => TextSpan(
    text: t,
    style: const TextStyle(color: PortfolioColors.purple),
  );

  static TextSpan _type(String t) => TextSpan(
    text: t,
    style: const TextStyle(color: PortfolioColors.primary),
  );

  static TextSpan _prop(String t) => TextSpan(
    text: t,
    style: const TextStyle(color: PortfolioColors.textPrimary),
  );

  static TextSpan _str(String t) => TextSpan(
    text: t,
    style: const TextStyle(color: PortfolioColors.accent),
  );

  static TextSpan _plain(String t) => TextSpan(text: t);
}

class _MetricsStrip extends StatelessWidget {
  const _MetricsStrip({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final columns = width >= 900 ? 4 : (width >= 540 ? 2 : 1);
    final rows = <List<MetricStat>>[];
    for (int i = 0; i < ResumeData.metrics.length; i += columns) {
      rows.add(
        ResumeData.metrics.sublist(
          i,
          (i + columns).clamp(0, ResumeData.metrics.length),
        ),
      );
    }

    return Column(
      children: [
        for (int r = 0; r < rows.length; r++) ...[
          if (r > 0) const SizedBox(height: 12),
          Row(
            children: [
              for (int c = 0; c < rows[r].length; c++) ...[
                if (c > 0) const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: PortfolioColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: PortfolioColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rows[r][c].value,
                          style: const TextStyle(
                            color: PortfolioColors.primary,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          rows[r][c].label,
                          style: const TextStyle(
                            color: PortfolioColors.textMuted,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}
