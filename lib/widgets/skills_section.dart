import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/data/resume_data.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';
import 'package:adarsh_portfolio/widgets/hover_card.dart';
import 'package:adarsh_portfolio/widgets/section_header.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const List<Color> _groupAccents = [
    PortfolioColors.primary,
    PortfolioColors.accent,
    PortfolioColors.indigo,
    PortfolioColors.purple,
    PortfolioColors.amber,
    PortfolioColors.primaryDim,
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 980 ? 3 : (width >= 640 ? 2 : 1);

    final rows = <Widget>[];
    for (int i = 0; i < ResumeData.skillGroups.length; i += columns) {
      final slice = ResumeData.skillGroups.sublist(
        i,
        (i + columns).clamp(0, ResumeData.skillGroups.length),
      );
      if (columns == 1) {
        rows.add(
          _SkillGroupCard(
            group: slice.first,
            accent: _groupAccents[i % _groupAccents.length],
          ),
        );
      } else {
        rows.add(
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int c = 0; c < columns; c++) ...[
                  if (c > 0) const SizedBox(width: 18),
                  Expanded(
                    child: c < slice.length
                        ? _SkillGroupCard(
                            group: slice[c],
                            accent:
                                _groupAccents[(i + c) % _groupAccents.length],
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        );
      }
      if (i + columns < ResumeData.skillGroups.length) {
        rows.add(const SizedBox(height: 18));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          indexLabel: '04 // TECHNICAL SKILLS',
          title: 'Technical Stack & Tools',
          subtitle:
              'Core technologies, architecture patterns, SDK integrations, and developer tooling used in daily production workflows.',
        ),
        const SizedBox(height: 28),
        ...rows,
      ],
    );
  }
}

class _SkillGroupCard extends StatelessWidget {
  const _SkillGroupCard({required this.group, required this.accent});

  final SkillGroup group;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(20),
      accentColor: accent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: accent.withValues(alpha: 0.3)),
                ),
                child: Icon(group.icon, size: 19, color: accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  group.title,
                  style: const TextStyle(
                    color: PortfolioColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final skill in group.skills)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: PortfolioColors.codeSurface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: PortfolioColors.borderStrong,
                    ),
                  ),
                  child: Text(
                    skill,
                    style: const TextStyle(
                      color: PortfolioColors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
