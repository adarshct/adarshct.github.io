import 'dart:ui';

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

  static Color _accentFor(ProjectCategory category) {
    return switch (category) {
      ProjectCategory.all => PortfolioColors.primary,
      ProjectCategory.ecommerceFood => PortfolioColors.primary,
      ProjectCategory.realTimeMaps => PortfolioColors.accent,
      ProjectCategory.businessPortal => PortfolioColors.indigo,
      ProjectCategory.healthcareService => PortfolioColors.purple,
    };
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
              'Selected apps built at Tequevia Technologies across Google Play & App Store. Tap any project card to inspect details and store links.',
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: PortfolioColors.codeSurface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: PortfolioColors.border),
          ),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final category in ProjectCategory.values)
                _FilterPill(
                  label: '${category.label} (${_countFor(category)})',
                  selected: _selectedCategory == category,
                  accent: _accentFor(category),
                  onTap: () => setState(() => _selectedCategory = category),
                ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.025),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          ),
          child: KeyedSubtree(
            key: ValueKey(_selectedCategory),
            child: isTwoColumn
                ? _buildTwoColumnGrid(context, projects)
                : Column(
                    children: [
                      for (int i = 0; i < projects.length; i++) ...[
                        if (i > 0) const SizedBox(height: 18),
                        _ProjectCard(
                          project: projects[i],
                          accent: _accentFor(projects[i].category),
                          stretchHeight: false,
                          onInspect: () => _openProjectDialog(
                            context,
                            projects[i],
                            _accentFor(projects[i].category),
                          ),
                        ),
                      ],
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildTwoColumnGrid(BuildContext context, List<ProjectItem> projects) {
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
                child: _ProjectCard(
                  project: first,
                  accent: _accentFor(first.category),
                  stretchHeight: true,
                  onInspect: () => _openProjectDialog(
                    context,
                    first,
                    _accentFor(first.category),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: second != null
                    ? _ProjectCard(
                        project: second,
                        accent: _accentFor(second.category),
                        stretchHeight: true,
                        onInspect: () => _openProjectDialog(
                          context,
                          second,
                          _accentFor(second.category),
                        ),
                      )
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

  void _openProjectDialog(
    BuildContext context,
    ProjectItem project,
    Color accent,
  ) {
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Close project details',
      barrierColor: Colors.black.withValues(alpha: 0.72),
      transitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (dialogContext, _, _) => Center(
        child: _ProjectCaseStudyDialog(project: project, accent: accent),
      ),
      transitionBuilder: (dialogContext, animation, _, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutBack,
          reverseCurve: Curves.easeIn,
        );
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.94, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}

class _FilterPill extends StatefulWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color accent;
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
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            color: widget.selected
                ? widget.accent.withValues(alpha: 0.16)
                : (_hovered
                      ? PortfolioColors.surfaceElevated
                      : Colors.transparent),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.selected
                  ? widget.accent.withValues(alpha: 0.7)
                  : Colors.transparent,
            ),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              color: widget.selected
                  ? widget.accent
                  : (_hovered
                        ? PortfolioColors.textPrimary
                        : PortfolioColors.textSecondary),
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
  const _ProjectCard({
    required this.project,
    required this.accent,
    required this.stretchHeight,
    required this.onInspect,
  });

  final ProjectItem project;
  final Color accent;
  final bool stretchHeight;
  final VoidCallback onInspect;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(22),
      accentColor: accent,
      onTap: onInspect,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      accent.withValues(alpha: 0.22),
                      accent.withValues(alpha: 0.06),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: accent.withValues(alpha: 0.35)),
                ),
                child: Icon(project.icon, color: accent, size: 22),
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
                      style: TextStyle(
                        color: accent,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: PortfolioColors.codeSurface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: PortfolioColors.border),
                ),
                child: Icon(
                  Icons.arrow_outward_rounded,
                  size: 15,
                  color: accent,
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
                Padding(
                  padding: const EdgeInsets.only(top: 7),
                  child: Icon(Icons.circle, size: 5, color: accent),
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

class _ProjectCaseStudyDialog extends StatelessWidget {
  const _ProjectCaseStudyDialog({
    required this.project,
    required this.accent,
  });

  final ProjectItem project;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 660, maxHeight: 680),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                decoration: BoxDecoration(
                  color: PortfolioColors.surface.withValues(alpha: 0.96),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: accent.withValues(alpha: 0.45),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.2),
                      blurRadius: 48,
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(26),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(
                                color: accent.withValues(alpha: 0.35),
                              ),
                            ),
                            child: Icon(project.icon, color: accent, size: 24),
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
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  project.subtitle,
                                  style: TextStyle(
                                    color: accent,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Close',
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(
                              Icons.close_rounded,
                              color: PortfolioColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const Divider(color: PortfolioColors.border, height: 1),
                      const SizedBox(height: 18),
                      const Text(
                        'KEY CONTRIBUTIONS & ARCHITECTURE',
                        style: TextStyle(
                          color: PortfolioColors.textMuted,
                          fontFamily: 'monospace',
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      for (int i = 0; i < project.highlights.length; i++) ...[
                        if (i > 0) const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Icon(
                                Icons.chevron_right_rounded,
                                size: 16,
                                color: accent,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                project.highlights[i],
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
                      const SizedBox(height: 20),
                      const Text(
                        'TECH STACK',
                        style: TextStyle(
                          color: PortfolioColors.textMuted,
                          fontFamily: 'monospace',
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final tech in project.techStack)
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
                                tech,
                                style: const TextStyle(
                                  color: PortfolioColors.textSecondary,
                                  fontFamily: 'monospace',
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      ),
                      if (project.links.isNotEmpty) ...[
                        const SizedBox(height: 22),
                        const Divider(color: PortfolioColors.border, height: 1),
                        const SizedBox(height: 16),
                        const Text(
                          'STORE LISTINGS',
                          style: TextStyle(
                            color: PortfolioColors.textMuted,
                            fontFamily: 'monospace',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            for (final link in project.links)
                              _StoreLinkChip(link: link),
                          ],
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
    );
  }
}
