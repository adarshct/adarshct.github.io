import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/data/resume_data.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';
import 'package:adarsh_portfolio/widgets/hover_card.dart';
import 'package:adarsh_portfolio/widgets/section_header.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final showRail = width >= 640;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          indexLabel: '02 // EXPERIENCE',
          title: 'Professional Experience',
          subtitle:
              'Building scalable, user-centric mobile products across e-commerce, delivery logistics, healthcare, and enterprise tools.',
        ),
        const SizedBox(height: 30),
        for (int i = 0; i < ResumeData.experiences.length; i++) ...[
          if (i > 0) const SizedBox(height: 20),
          _TimelineEntry(
            item: ResumeData.experiences[i],
            showRail: showRail,
            isLast: i == ResumeData.experiences.length - 1,
          ),
        ],
      ],
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({
    required this.item,
    required this.showRail,
    required this.isLast,
  });

  final ExperienceItem item;
  final bool showRail;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final accent = item.isCurrent
        ? PortfolioColors.accent
        : PortfolioColors.primary;
    final card = _ExperienceCard(item: item, accent: accent);

    if (!showRail) return card;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                const SizedBox(height: 24),
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: accent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: PortfolioColors.background,
                      width: 2.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.65),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.only(top: 8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            accent.withValues(alpha: 0.7),
                            PortfolioColors.primary.withValues(alpha: 0.2),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(child: card),
        ],
      ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  const _ExperienceCard({required this.item, required this.accent});

  final ExperienceItem item;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = PortfolioLayout.isMobile(width);

    return HoverCard(
      padding: EdgeInsets.all(isCompact ? 18 : 24),
      accentColor: accent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 12,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(
                          color: accent.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Icon(
                        item.isCurrent
                            ? Icons.workspace_premium_outlined
                            : Icons.terminal_rounded,
                        size: 20,
                        color: accent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.role,
                            style: const TextStyle(
                              color: PortfolioColors.textPrimary,
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${item.company} • ${item.location}',
                            style: TextStyle(
                              color: accent,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: item.isCurrent
                        ? PortfolioColors.accent.withValues(alpha: 0.12)
                        : PortfolioColors.codeSurface,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: item.isCurrent
                          ? PortfolioColors.accent.withValues(alpha: 0.38)
                          : PortfolioColors.borderStrong,
                    ),
                  ),
                  child: Text(
                    item.period,
                    style: TextStyle(
                      color: item.isCurrent
                          ? PortfolioColors.accent
                          : PortfolioColors.textSecondary,
                      fontFamily: 'monospace',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Divider(color: PortfolioColors.border, height: 1),
          const SizedBox(height: 16),
          for (int i = 0; i < item.highlights.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    size: 16,
                    color: accent,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.highlights[i],
                    style: const TextStyle(
                      color: PortfolioColors.textSecondary,
                      fontSize: 14.5,
                      height: 1.62,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
