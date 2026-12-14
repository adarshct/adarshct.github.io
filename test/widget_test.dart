import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:adarsh_portfolio/main.dart';

void main() {
  testWidgets('Portfolio renders cleanly on desktop and mobile widths', (
    tester,
  ) async {
    Future<void> pumpAtSize(Size size) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const AdarshPortfolioApp());
      await tester.pumpAndSettle();

      expect(find.text('ADARSH C'), findsOneWidget);
      expect(find.text('Flutter Developer'), findsAtLeastNWidgets(1));
      expect(find.text('HomiFresh'), findsOneWidget);
      expect(find.text('Dottimo'), findsOneWidget);
      expect(find.text('Surya Rewarding Point'), findsOneWidget);
    }

    await pumpAtSize(const Size(1440, 900));
    await pumpAtSize(const Size(390, 844));
  });

  testWidgets('Interactive IDE tabs, project filter, and case-study modal work', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const AdarshPortfolioApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('capabilities.yaml'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Cashfree, Razorpay'), findsOneWidget);

    final filterFinder = find.textContaining('Real-Time & Maps');
    await tester.ensureVisible(filterFinder);
    await tester.tap(filterFinder);
    await tester.pumpAndSettle();

    expect(find.text('Dottimo'), findsOneWidget);
    expect(find.text('HomiFresh'), findsNothing);

    final dottimoFinder = find.text('Dottimo');
    await tester.ensureVisible(dottimoFinder);
    await tester.tap(dottimoFinder);
    await tester.pumpAndSettle();

    expect(find.text('KEY CONTRIBUTIONS & ARCHITECTURE'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    expect(find.text('KEY CONTRIBUTIONS & ARCHITECTURE'), findsNothing);
  });
}
