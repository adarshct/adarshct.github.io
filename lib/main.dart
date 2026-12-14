import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/pages/portfolio_page.dart';
import 'package:adarsh_portfolio/theme/portfolio_theme.dart';

void main() {
  runApp(const AdarshPortfolioApp());
}

class AdarshPortfolioApp extends StatelessWidget {
  const AdarshPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adarsh C — Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: PortfolioTheme.darkTheme,
      home: const PortfolioPage(),
    );
  }
}
