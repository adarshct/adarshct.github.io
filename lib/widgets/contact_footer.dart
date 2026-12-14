import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/data/resume_data.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';
import 'package:adarsh_portfolio/utils/link_helper.dart';
import 'package:adarsh_portfolio/widgets/hover_card.dart';
import 'package:adarsh_portfolio/widgets/section_header.dart';

class ContactFooter extends StatelessWidget {
  const ContactFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 920 ? 4 : (width >= 580 ? 2 : 1);

    final cards = [
      _ContactTile(
        icon: Icons.mail_outline_rounded,
        title: 'Email',
        subtitle: ResumeData.email,
        accentColor: PortfolioColors.primary,
        onTap: () => LinkHelper.open(context, 'mailto:${ResumeData.email}'),
        onCopy: () => LinkHelper.copy(
          context,
          value: ResumeData.email,
          label: 'Email',
        ),
      ),
      _ContactTile(
        icon: Icons.phone_outlined,
        title: 'Phone',
        subtitle: ResumeData.phone,
        accentColor: PortfolioColors.accent,
        onTap: () => LinkHelper.open(context, 'tel:${ResumeData.rawPhone}'),
        onCopy: () => LinkHelper.copy(
          context,
          value: ResumeData.rawPhone,
          label: 'Phone',
        ),
      ),
      _ContactTile(
        icon: Icons.work_outline_rounded,
        title: 'LinkedIn',
        subtitle: 'linkedin.com/in/adarshc08',
        accentColor: PortfolioColors.indigo,
        onTap: () => LinkHelper.open(context, ResumeData.linkedInUrl),
      ),
      _ContactTile(
        icon: Icons.code_rounded,
        title: 'GitHub',
        subtitle: 'github.com/adarshct',
        accentColor: PortfolioColors.purple,
        onTap: () => LinkHelper.open(context, ResumeData.githubUrl),
      ),
    ];

    final rows = <Widget>[];
    for (int i = 0; i < cards.length; i += columns) {
      final slice = cards.sublist(i, (i + columns).clamp(0, cards.length));
      if (columns == 1) {
        rows.add(slice.first);
      } else {
        rows.add(
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int c = 0; c < slice.length; c++) ...[
                  if (c > 0) const SizedBox(width: 14),
                  Expanded(child: slice[c]),
                ],
              ],
            ),
          ),
        );
      }
      if (i + columns < cards.length) {
        rows.add(const SizedBox(height: 14));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          indexLabel: '06 // CONTACT',
          title: "Let's Connect",
          subtitle:
              'Reach out via email, phone, LinkedIn, or GitHub to discuss Flutter mobile roles and collaborations.',
        ),
        const SizedBox(height: 26),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                PortfolioColors.primary.withValues(alpha: 0.14),
                PortfolioColors.indigo.withValues(alpha: 0.10),
                PortfolioColors.surface,
              ],
            ),
            border: Border.all(
              color: PortfolioColors.primary.withValues(alpha: 0.35),
            ),
          ),
          child: Wrap(
            spacing: 20,
            runSpacing: 16,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Looking for a Flutter Developer?',
                    style: TextStyle(
                      color: PortfolioColors.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Clean Architecture, BLoC/Cubit, GetX, Firebase, payments, and real-time mobile apps.',
                    style: TextStyle(
                      color: PortfolioColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ElevatedButton.icon(
                    onPressed: () =>
                        LinkHelper.open(context, 'mailto:${ResumeData.email}'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: PortfolioColors.primary,
                      foregroundColor: PortfolioColors.background,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                    icon: const Icon(Icons.mail_outline_rounded, size: 17),
                    label: const Text(
                      'Send Email',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => LinkHelper.copy(
                      context,
                      value: ResumeData.portfolioUrl,
                      label: 'Portfolio URL',
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: PortfolioColors.textPrimary,
                      side: const BorderSide(
                        color: PortfolioColors.borderStrong,
                      ),
                      backgroundColor: PortfolioColors.codeSurface,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                    icon: const Icon(
                      Icons.link_rounded,
                      size: 17,
                      color: PortfolioColors.accent,
                    ),
                    label: const Text(
                      'Copy Portfolio Link',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        ...rows,
        const SizedBox(height: 52),
        const Divider(color: PortfolioColors.border, height: 1),
        const SizedBox(height: 22),
        const SizedBox(
          width: double.infinity,
          child: Wrap(
            spacing: 16,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text(
                'Adarsh C • Flutter Developer',
                style: TextStyle(
                  color: PortfolioColors.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Built with Flutter Web • Hosted on GitHub Pages',
                style: TextStyle(
                  color: PortfolioColors.textMuted,
                  fontFamily: 'monospace',
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
    this.onCopy,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;
  final VoidCallback? onCopy;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(18),
      accentColor: accentColor,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.28),
                  ),
                ),
                child: Icon(icon, size: 18, color: accentColor),
              ),
              const Spacer(),
              if (onCopy != null)
                IconButton(
                  tooltip: 'Copy $title',
                  visualDensity: VisualDensity.compact,
                  onPressed: onCopy,
                  icon: const Icon(
                    Icons.copy_rounded,
                    size: 16,
                    color: PortfolioColors.textMuted,
                  ),
                )
              else
                Icon(
                  Icons.open_in_new_rounded,
                  size: 16,
                  color: accentColor,
                ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              color: PortfolioColors.textMuted,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: PortfolioColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
