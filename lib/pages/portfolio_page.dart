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

  double _scrollOffset = 0;
  double _scrollProgress = 0;
  int _activeIndex = 0;
  bool _showBackToTop = false;

  late final List<GlobalKey> _sectionKeys = [
    _aboutKey,
    _experienceKey,
    _projectsKey,
    _skillsKey,
    _educationKey,
    _contactKey,
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final offset = position.pixels;
    final maxScroll = position.maxScrollExtent;
    final progress = maxScroll > 0 ? (offset / maxScroll).clamp(0.0, 1.0) : 0.0;
    final shouldShow = offset > 420;
    final activeIdx = _computeActiveSection(maxScroll, offset);

    if (offset != _scrollOffset ||
        progress != _scrollProgress ||
        shouldShow != _showBackToTop ||
        activeIdx != _activeIndex) {
      setState(() {
        _scrollOffset = offset;
        _scrollProgress = progress;
        _showBackToTop = shouldShow;
        _activeIndex = activeIdx;
      });
    }
  }

  int _computeActiveSection(double maxScroll, double offset) {
    if (maxScroll > 0 && offset >= maxScroll - 80) {
      return _sectionKeys.length - 1;
    }

    int current = 0;
    for (int i = 0; i < _sectionKeys.length; i++) {
      final ctx = _sectionKeys[i].currentContext;
      if (ctx == null) continue;
      final renderObj = ctx.findRenderObject();
      if (renderObj is RenderBox && renderObj.hasSize) {
        final top = renderObj.localToGlobal(Offset.zero).dy;
        if (top <= 190) {
          current = i;
        }
      }
    }
    return current;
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
      duration: const Duration(milliseconds: 540),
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
    final sectionGap = width >= 720 ? 92.0 : 60.0;

    return Scaffold(
      body: DeveloperBackground(
        scrollOffset: _scrollOffset,
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Column(
                children: [
                  DevNavBar(
                    onBrandTap: _scrollToTop,
                    activeIndex: _activeIndex,
                    scrollProgress: _scrollProgress,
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
                          vertical: width >= 720 ? 54 : 30,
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
                child: AnimatedScale(
                  scale: _showBackToTop ? 1.0 : 0.85,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutBack,
                  child: AnimatedOpacity(
                    opacity: _showBackToTop ? 1 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: IgnorePointer(
                      ignoring: !_showBackToTop,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: PortfolioColors.brandGradient,
                          borderRadius: BorderRadius.circular(13),
                          boxShadow: [
                            BoxShadow(
                              color: PortfolioColors.primary.withValues(
                                alpha: 0.35,
                              ),
                              blurRadius: 18,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: IconButton(
                          tooltip: 'Back to top',
                          onPressed: _scrollToTop,
                          icon: const Icon(
                            Icons.keyboard_arrow_up_rounded,
                            color: PortfolioColors.background,
                          ),
                        ),
                      ),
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
