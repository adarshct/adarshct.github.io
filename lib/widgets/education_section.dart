import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/data/resume_data.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';
import 'package:adarsh_portfolio/utils/link_helper.dart';
import 'package:adarsh_portfolio/widgets/hover_card.dart';
import 'package:adarsh_portfolio/widgets/section_header.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isTwoColumn = MediaQuery.sizeOf(context).width >= 860;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          indexLabel: '05 // EDUCATION & LANGUAGES',
          title: 'Academic Background',
          subtitle:
              'Formal foundation in Computer Engineering & Commerce alongside multilingual communication.',
        ),
        const SizedBox(height: 28),
        if (isTwoColumn)
          const IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 3, child: _EducationCard()),
                SizedBox(width: 20),
                Expanded(flex: 2, child: _LanguagesCard()),
              ],
            ),
          )
        else ...const [
          _EducationCard(),
          SizedBox(height: 18),
          _LanguagesCard(),
        ],
      ],
    );
  }
}

class _EducationCard extends StatelessWidget {
  const _EducationCard();

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: PortfolioColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: PortfolioColors.primary.withValues(alpha: 0.28),
                  ),
                ),
                child: const Icon(
                  Icons.school_outlined,
                  color: PortfolioColors.primary,
                  size: 19,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Education',
                  style: TextStyle(
                    color: PortfolioColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          for (int i = 0; i < ResumeData.education.length; i++) ...[
            if (i > 0) ...[
              const SizedBox(height: 16),
              const Divider(color: PortfolioColors.border, height: 1),
              const SizedBox(height: 16),
            ],
            _EducationRow(item: ResumeData.education[i]),
          ],
        ],
      ),
    );
  }
}

class _EducationRow extends StatelessWidget {
  const _EducationRow({required this.item});

  final EducationItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.degree,
                style: const TextStyle(
                  color: PortfolioColors.textPrimary,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.institution,
                style: const TextStyle(
                  color: PortfolioColors.textMuted,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: PortfolioColors.codeSurface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: PortfolioColors.border),
          ),
          child: Text(
            item.period,
            style: const TextStyle(
              color: PortfolioColors.primary,
              fontFamily: 'monospace',
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _LanguagesCard extends StatelessWidget {
  const _LanguagesCard();

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(22),
      accentColor: PortfolioColors.accent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: PortfolioColors.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: PortfolioColors.accent.withValues(alpha: 0.28),
                  ),
                ),
                child: const Icon(
                  Icons.translate_rounded,
                  color: PortfolioColors.accent,
                  size: 19,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Languages & Info',
                  style: TextStyle(
                    color: PortfolioColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Languages Spoken',
            style: TextStyle(
              color: PortfolioColors.textMuted,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final lang in ResumeData.languages)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: PortfolioColors.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: PortfolioColors.accent.withValues(alpha: 0.32),
                    ),
                  ),
                  child: Text(
                    lang,
                    style: const TextStyle(
                      color: PortfolioColors.textPrimary,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: PortfolioColors.border, height: 1),
          const SizedBox(height: 14),
          const Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 16,
                color: PortfolioColors.primary,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  ResumeData.location,
                  style: TextStyle(
                    color: PortfolioColors.textSecondary,
                    fontSize: 13.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () => LinkHelper.copy(
              context,
              value: ResumeData.portfolioUrl,
              label: 'Portfolio URL',
            ),
            child: const MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Row(
                children: [
                  Icon(
                    Icons.public_rounded,
                    size: 16,
                    color: PortfolioColors.accent,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      ResumeData.portfolioUrl,
                      style: TextStyle(
                        color: PortfolioColors.primary,
                        fontFamily: 'monospace',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(
                    Icons.copy_rounded,
                    size: 14,
                    color: PortfolioColors.textMuted,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
