import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';
import 'package:adarsh_portfolio/widgets/background_grid.dart';
import 'package:adarsh_portfolio/widgets/contact_footer.dart';
import 'package:adarsh_portfolio/widgets/dev_nav_bar.dart';
import 'package:adarsh_portfolio/widgets/education_section.dart';
import 'package:adarsh_portfolio/widgets/experience_section.dart';
import 'package:adarsh_portfolio/widgets/hero_section.dart';
import 'package:adarsh_portfolio/widgets/projects_section.dart';
import 'package:adarsh_portfolio/widgets/skills_section.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();

  final _aboutKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _educationKey = GlobalKey();
  final _contactKey = GlobalKey();

  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final shouldShow = _scrollController.offset > 420;
    if (shouldShow != _showBackToTop) {
      setState(() => _showBackToTop = shouldShow);
    }
  }

  Future<void> _scrollToTop() async {
    await _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _scrollToSection(GlobalKey key) async {
    final targetContext = key.currentContext;
    if (targetContext == null) return;
    await Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
      alignment: 0.04,
    );
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPad = PortfolioLayout.horizontalPadding(width);
    final sectionGap = width >= 720 ? 84.0 : 56.0;

    return Scaffold(
      body: DeveloperBackground(
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Column(
                children: [
                  DevNavBar(
                    onBrandTap: _scrollToTop,
                    destinations: [
                      NavDestination(
                        label: 'About',
                        onTap: _scrollToTop,
                      ),
                      NavDestination(
                        label: 'Experience',
                        onTap: () => _scrollToSection(_experienceKey),
                      ),
                      NavDestination(
                        label: 'Projects',
                        onTap: () => _scrollToSection(_projectsKey),
                      ),
                      NavDestination(
                        label: 'Skills',
                        onTap: () => _scrollToSection(_skillsKey),
                      ),
                      NavDestination(
                        label: 'Education',
                        onTap: () => _scrollToSection(_educationKey),
                      ),
                      NavDestination(
                        label: 'Contact',
                        onTap: () => _scrollToSection(_contactKey),
                      ),
                    ],
                  ),
                  Expanded(
                    child: SelectionArea(
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPad,
                          vertical: width >= 720 ? 52 : 30,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              maxWidth: PortfolioLayout.maxWidth,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                KeyedSubtree(
                                  key: _aboutKey,
                                  child: HeroSection(
                                    onExploreProjects: () =>
                                        _scrollToSection(_projectsKey),
                                    onContactTap: () =>
                                        _scrollToSection(_contactKey),
                                  ),
                                ),
                                SizedBox(height: sectionGap),
                                KeyedSubtree(
                                  key: _experienceKey,
                                  child: const ExperienceSection(),
                                ),
                                SizedBox(height: sectionGap),
                                KeyedSubtree(
                                  key: _projectsKey,
                                  child: const ProjectsSection(),
                                ),
                                SizedBox(height: sectionGap),
                                KeyedSubtree(
                                  key: _skillsKey,
                                  child: const SkillsSection(),
                                ),
                                SizedBox(height: sectionGap),
                                KeyedSubtree(
                                  key: _educationKey,
                                  child: const EducationSection(),
                                ),
                                SizedBox(height: sectionGap),
                                KeyedSubtree(
                                  key: _contactKey,
                                  child: const ContactFooter(),
                                ),
                                const SizedBox(height: 28),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                right: 22,
                bottom: 22,
                child: AnimatedOpacity(
                  opacity: _showBackToTop ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: IgnorePointer(
                    ignoring: !_showBackToTop,
                    child: FloatingActionButton.small(
                      tooltip: 'Back to top',
                      backgroundColor: PortfolioColors.surfaceElevated,
                      foregroundColor: PortfolioColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: PortfolioColors.primary.withValues(
                            alpha: 0.45,
                          ),
                        ),
                      ),
                      onPressed: _scrollToTop,
                      child: const Icon(Icons.keyboard_arrow_up_rounded),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
