import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/data/resume_data.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';
import 'package:adarsh_portfolio/utils/link_helper.dart';
import 'package:adarsh_portfolio/widgets/hover_card.dart';
import 'package:adarsh_portfolio/widgets/section_header.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  ProjectCategory _selectedCategory = ProjectCategory.all;

  List<ProjectItem> get _filteredProjects {
    if (_selectedCategory == ProjectCategory.all) {
      return ResumeData.projects;
    }
    return ResumeData.projects
        .where((project) => project.category == _selectedCategory)
        .toList();
  }

  int _countFor(ProjectCategory category) {
    if (category == ProjectCategory.all) return ResumeData.projects.length;
    return ResumeData.projects
        .where((project) => project.category == category)
        .length;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isTwoColumn = width >= 880;
    final projects = _filteredProjects;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          indexLabel: '03 // SELECTED PROJECTS',
          title: 'Production Apps & Multi-App Platforms',
          subtitle:
              'Selected work delivered at Tequevia Technologies across Google Play & App Store — including real-time delivery tracking, payments, and enterprise workflows.',
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final category in ProjectCategory.values)
              _FilterPill(
                label: '${category.label} (${_countFor(category)})',
                selected: _selectedCategory == category,
                onTap: () => setState(() => _selectedCategory = category),
              ),
          ],
        ),
        const SizedBox(height: 24),
        if (isTwoColumn)
          _buildTwoColumnGrid(projects)
        else
          Column(
            children: [
              for (int i = 0; i < projects.length; i++) ...[
                if (i > 0) const SizedBox(height: 18),
                _ProjectCard(project: projects[i], stretchHeight: false),
              ],
            ],
          ),
      ],
    );
  }

  Widget _buildTwoColumnGrid(List<ProjectItem> projects) {
    final rows = <Widget>[];
    for (int i = 0; i < projects.length; i += 2) {
      final first = projects[i];
      final second = i + 1 < projects.length ? projects[i + 1] : null;
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _ProjectCard(project: first, stretchHeight: true),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: second != null
                    ? _ProjectCard(project: second, stretchHeight: true)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
      if (i + 2 < projects.length) {
        rows.add(const SizedBox(height: 20));
      }
    }
    return Column(children: rows);
  }
}

class _FilterPill extends StatefulWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_FilterPill> createState() => _FilterPillState();
}

class _FilterPillState extends State<_FilterPill> {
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: widget.selected
                ? PortfolioColors.primary.withValues(alpha: 0.16)
                : (_hovered
                      ? PortfolioColors.surfaceElevated
                      : PortfolioColors.surface),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.selected
                  ? PortfolioColors.primary
                  : (_hovered
                        ? PortfolioColors.borderStrong
                        : PortfolioColors.border),
            ),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              color: widget.selected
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

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project, required this.stretchHeight});

  final ProjectItem project;
  final bool stretchHeight;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: PortfolioColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: PortfolioColors.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(
                  project.icon,
                  color: PortfolioColors.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.name,
                      style: const TextStyle(
                        color: PortfolioColors.textPrimary,
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      project.subtitle,
                      style: const TextStyle(
                        color: PortfolioColors.primary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (int i = 0; i < project.highlights.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 7),
                  child: Icon(
                    Icons.circle,
                    size: 5,
                    color: PortfolioColors.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    project.highlights[i],
                    style: const TextStyle(
                      color: PortfolioColors.textSecondary,
                      fontSize: 13.5,
                      height: 1.55,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tech in project.techStack)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: PortfolioColors.codeSurface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: PortfolioColors.border),
                  ),
                  child: Text(
                    tech,
                    style: const TextStyle(
                      color: PortfolioColors.textMuted,
                      fontFamily: 'monospace',
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
          if (project.links.isNotEmpty) ...[
            if (stretchHeight) const Spacer() else const SizedBox(height: 18),
            const SizedBox(height: 16),
            const Divider(color: PortfolioColors.border, height: 1),
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final link in project.links) _StoreLinkChip(link: link),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StoreLinkChip extends StatefulWidget {
  const _StoreLinkChip({required this.link});

  final PortfolioLink link;

  @override
  State<_StoreLinkChip> createState() => _StoreLinkChipState();
}

class _StoreLinkChipState extends State<_StoreLinkChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isApple = widget.link.kind == LinkKind.appStore;
    final badgeColor = isApple
        ? PortfolioColors.purple
        : PortfolioColors.accent;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => LinkHelper.open(context, widget.link.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color: _hovered
                ? badgeColor.withValues(alpha: 0.16)
                : PortfolioColors.codeSurface,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: _hovered ? badgeColor : PortfolioColors.borderStrong,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isApple ? Icons.apple_rounded : Icons.shop_rounded,
                size: 15,
                color: badgeColor,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  widget.link.label,
                  style: TextStyle(
                    color: _hovered
                        ? PortfolioColors.textPrimary
                        : PortfolioColors.textSecondary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 5),
              Icon(
                Icons.open_in_new_rounded,
                size: 12.5,
                color: _hovered ? badgeColor : PortfolioColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
