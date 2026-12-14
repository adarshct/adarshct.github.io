import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/data/resume_data.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';
import 'package:adarsh_portfolio/widgets/hover_card.dart';
import 'package:adarsh_portfolio/widgets/section_header.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          indexLabel: '02 // EXPERIENCE',
          title: 'Professional Experience',
          subtitle:
              'Building scalable, user-centric mobile products across e-commerce, delivery logistics, healthcare, and enterprise tools.',
        ),
        const SizedBox(height: 28),
        for (int i = 0; i < ResumeData.experiences.length; i++) ...[
          if (i > 0) const SizedBox(height: 18),
          _ExperienceCard(item: ResumeData.experiences[i]),
        ],
      ],
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  const _ExperienceCard({required this.item});

  final ExperienceItem item;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = PortfolioLayout.isMobile(width);

    return HoverCard(
      padding: EdgeInsets.all(isCompact ? 18 : 24),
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
                      width: 11,
                      height: 11,
                      decoration: BoxDecoration(
                        color: item.isCurrent
                            ? PortfolioColors.accent
                            : PortfolioColors.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color:
                                (item.isCurrent
                                        ? PortfolioColors.accent
                                        : PortfolioColors.primary)
                                    .withValues(alpha: 0.45),
                            blurRadius: 10,
                          ),
                        ],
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
                            style: const TextStyle(
                              color: PortfolioColors.primary,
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
                          ? PortfolioColors.accent.withValues(alpha: 0.35)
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
                      fontSize: 12.5,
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
                const Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    size: 16,
                    color: PortfolioColors.primary,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.highlights[i],
                    style: const TextStyle(
                      color: PortfolioColors.textSecondary,
                      fontSize: 14.5,
                      height: 1.6,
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
