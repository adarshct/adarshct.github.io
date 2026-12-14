import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/data/resume_data.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';
import 'package:adarsh_portfolio/utils/link_helper.dart';
import 'package:adarsh_portfolio/widgets/hover_card.dart';
import 'package:adarsh_portfolio/widgets/reveal_motion.dart';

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
    final isWide = width >= 940;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isWide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 6,
                child: RevealMotion(
                  child: _IntroColumn(
                    onExploreProjects: onExploreProjects,
                    onContactTap: onContactTap,
                  ),
                ),
              ),
              const SizedBox(width: 38),
              const Expanded(
                flex: 5,
                child: RevealMotion(
                  delay: Duration(milliseconds: 140),
                  child: _DeveloperTerminalCard(),
                ),
              ),
            ],
          )
        else ...[
          RevealMotion(
            child: _IntroColumn(
              onExploreProjects: onExploreProjects,
              onContactTap: onContactTap,
            ),
          ),
          const SizedBox(height: 30),
          const RevealMotion(
            delay: Duration(milliseconds: 120),
            child: _DeveloperTerminalCard(),
          ),
        ],
        const SizedBox(height: 38),
        RevealMotion(
          delay: const Duration(milliseconds: 220),
          child: _MetricsStrip(width: width),
        ),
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
    final titleSize = width >= 720 ? 54.0 : 40.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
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
                decoration: BoxDecoration(
                  color: PortfolioColors.accent,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: PortfolioColors.accent.withValues(alpha: 0.7),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Flexible(
                child: Text(
                  'Open to Flutter Roles • Kozhikode, India',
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
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              PortfolioColors.textPrimary,
              Color(0xFFE0F2FE),
              PortfolioColors.primary,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          child: Text(
            ResumeData.name.toUpperCase(),
            style: TextStyle(
              color: PortfolioColors.textPrimary,
              fontSize: titleSize,
              fontWeight: FontWeight.w700,
              letterSpacing: -1.3,
              height: 1.05,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(
                color: PortfolioColors.primary.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(7),
                border: Border.all(
                  color: PortfolioColors.primary.withValues(alpha: 0.3),
                ),
              ),
              child: const Text(
                '>_',
                style: TextStyle(
                  color: PortfolioColors.primary,
                  fontFamily: 'monospace',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 10),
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
        const SizedBox(height: 18),
        const Text(
          ResumeData.summary,
          style: TextStyle(
            color: PortfolioColors.textSecondary,
            fontSize: 15.5,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 26),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _GradientActionButton(
              icon: Icons.rocket_launch_rounded,
              label: 'Explore Projects',
              onTap: onExploreProjects,
            ),
            _OutlineActionButton(
              icon: Icons.send_rounded,
              label: 'Contact Me',
              accent: PortfolioColors.primary,
              onTap: onContactTap,
            ),
            _OutlineActionButton(
              icon: Icons.code_rounded,
              label: 'GitHub',
              accent: PortfolioColors.indigo,
              onTap: () => LinkHelper.open(context, ResumeData.githubUrl),
            ),
            _OutlineActionButton(
              icon: Icons.work_outline_rounded,
              label: 'LinkedIn',
              accent: PortfolioColors.accent,
              onTap: () => LinkHelper.open(context, ResumeData.linkedInUrl),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 18,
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

class _GradientActionButton extends StatefulWidget {
  const _GradientActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  State<_GradientActionButton> createState() => _GradientActionButtonState();
}

class _GradientActionButtonState extends State<_GradientActionButton> {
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
          transform: _hovered
              ? Matrix4.translationValues(0, -2, 0)
              : Matrix4.identity(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            gradient: PortfolioColors.brandGradient,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: PortfolioColors.primary.withValues(
                  alpha: _hovered ? 0.36 : 0.2,
                ),
                blurRadius: _hovered ? 24 : 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, size: 18, color: PortfolioColors.background),
              const SizedBox(width: 9),
              Text(
                widget.label,
                style: const TextStyle(
                  color: PortfolioColors.background,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OutlineActionButton extends StatefulWidget {
  const _OutlineActionButton({
    required this.icon,
    required this.label,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color accent;
  final VoidCallback onTap;

  @override
  State<_OutlineActionButton> createState() => _OutlineActionButtonState();
}

class _OutlineActionButtonState extends State<_OutlineActionButton> {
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
          transform: _hovered
              ? Matrix4.translationValues(0, -2, 0)
              : Matrix4.identity(),
          padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 14),
          decoration: BoxDecoration(
            color: _hovered
                ? widget.accent.withValues(alpha: 0.12)
                : PortfolioColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hovered ? widget.accent : PortfolioColors.borderStrong,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, size: 17, color: widget.accent),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: const TextStyle(
                  color: PortfolioColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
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
            const SizedBox(width: 5),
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

class _DeveloperTerminalCard extends StatefulWidget {
  const _DeveloperTerminalCard();

  @override
  State<_DeveloperTerminalCard> createState() => _DeveloperTerminalCardState();
}

class _DeveloperTerminalCardState extends State<_DeveloperTerminalCard> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            PortfolioColors.primary.withValues(alpha: 0.45),
            PortfolioColors.indigo.withValues(alpha: 0.25),
            PortfolioColors.borderStrong,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: PortfolioColors.primary.withValues(alpha: 0.14),
            blurRadius: 42,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      padding: const EdgeInsets.all(1.2),
      child: Container(
        decoration: BoxDecoration(
          color: PortfolioColors.codeSurface,
          borderRadius: BorderRadius.circular(19),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: const BoxDecoration(
                color: PortfolioColors.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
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
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _TerminalTab(
                            label: 'profile.dart',
                            selected: _selectedTab == 0,
                            onTap: () => setState(() => _selectedTab = 0),
                          ),
                          const SizedBox(width: 6),
                          _TerminalTab(
                            label: 'capabilities.yaml',
                            selected: _selectedTab == 1,
                            onTap: () => setState(() => _selectedTab = 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 240),
                switchInCurve: Curves.easeOutCubic,
                transitionBuilder: (child, anim) => FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.04),
                      end: Offset.zero,
                    ).animate(anim),
                    child: child,
                  ),
                ),
                child: _selectedTab == 0
                    ? _buildProfileSnippet()
                    : _buildCapabilitiesSnippet(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSnippet() {
    return SelectableText.rich(
      key: const ValueKey('profile_tab'),
      TextSpan(
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 12.8,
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
          _prop('  platforms: '),
          _plain('['),
          _str("'Android'"),
          _plain(', '),
          _str("'iOS'"),
          _plain(', '),
          _str("'Web'"),
          _plain('],\n'),
          _prop('  aiWorkflow: '),
          _plain('['),
          _str("'Amazon Q'"),
          _plain(', '),
          _str("'Antigravity IDE'"),
          _plain('],\n'),
          _prop('  openToCollaborate: '),
          _kw('true'),
          _plain(',\n'),
          _plain(');'),
        ],
      ),
    );
  }

  Widget _buildCapabilitiesSnippet() {
    return SelectableText.rich(
      key: const ValueKey('capabilities_tab'),
      TextSpan(
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 12.8,
          height: 1.65,
          color: PortfolioColors.textSecondary,
        ),
        children: [
          _type('domains:\n'),
          _plain('  - '),
          _str('Food Delivery & Logistics (Multi-App)\n'),
          _plain('  - '),
          _str('E-Commerce, Healthcare & Sports Retail\n'),
          _plain('  - '),
          _str('Hostel, SIM Sales & Rewards Portals\n\n'),
          _type('integrations:\n'),
          _prop('  payments: '),
          _str('[Cashfree, Razorpay]\n'),
          _prop('  realtime: '),
          _str('[WebSocket, MQTT, Google Maps]\n'),
          _prop('  hardware: '),
          _str('[QR Scanner, Bluetooth Thermal Print]\n'),
          _prop('  firebase: '),
          _str('[FCM, Firestore, Firebase Storage]\n'),
          _prop('  deep_links: '),
          _kw('enabled'),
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

class _TerminalTab extends StatefulWidget {
  const _TerminalTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_TerminalTab> createState() => _TerminalTabState();
}

class _TerminalTabState extends State<_TerminalTab> {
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
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: widget.selected
                ? PortfolioColors.primary.withValues(alpha: 0.14)
                : (_hovered ? PortfolioColors.surfaceElevated : Colors.transparent),
            borderRadius: BorderRadius.circular(7),
            border: Border.all(
              color: widget.selected
                  ? PortfolioColors.primary.withValues(alpha: 0.45)
                  : Colors.transparent,
            ),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              color: widget.selected
                  ? PortfolioColors.primary
                  : PortfolioColors.textMuted,
              fontFamily: 'monospace',
              fontSize: 12,
              fontWeight: widget.selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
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

    const accents = [
      PortfolioColors.primary,
      PortfolioColors.accent,
      PortfolioColors.indigo,
      PortfolioColors.purple,
    ];
    const icons = [
      Icons.timeline_rounded,
      Icons.apps_rounded,
      Icons.devices_rounded,
      Icons.architecture_rounded,
    ];

    int itemIndex = 0;
    return Column(
      children: [
        for (int r = 0; r < rows.length; r++) ...[
          if (r > 0) const SizedBox(height: 12),
          Row(
            children: [
              for (int c = 0; c < rows[r].length; c++) ...[
                if (c > 0) const SizedBox(width: 12),
                Expanded(
                  child: _MetricTile(
                    stat: rows[r][c],
                    accent: accents[itemIndex % accents.length],
                    icon: icons[itemIndex++ % icons.length],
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

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.stat,
    required this.accent,
    required this.icon,
  });

  final MetricStat stat;
  final Color accent;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final numericMatch = RegExp(r'^(\d+)(\+.*)$').firstMatch(stat.value);

    return HoverCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      accentColor: accent,
      borderRadius: 15,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: accent.withValues(alpha: 0.28)),
            ),
            child: Icon(icon, size: 20, color: accent),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (numericMatch != null)
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: 0,
                      end: double.parse(numericMatch.group(1)!),
                    ),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.easeOutCubic,
                    builder: (context, val, _) {
                      return Text(
                        '${val.round()}${numericMatch.group(2)!}',
                        style: TextStyle(
                          color: accent,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      );
                    },
                  )
                else
                  Text(
                    stat.value,
                    style: TextStyle(
                      color: accent,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                const SizedBox(height: 3),
                Text(
                  stat.label,
                  style: const TextStyle(
                    color: PortfolioColors.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
