import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/icons/icons.dart';
import 'package:prism_ui/prism_ui.dart';

void main() {
  testWidgets('UiLocalizations and ViewScope work with built-in fallbacks', (
    tester,
  ) async {
    late String backLabel;
    late bool isMobile;

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(390, 844)),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Builder(
            builder: (context) {
              backLabel = UiLocalizations.of(context).back;
              isMobile = ViewScope.isMobileOf(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );

    expect(backLabel, 'Back');
    expect(isMobile, isTrue);
  });

  testWidgets(
    'PrismBridge and NavigationDock support icon, badge, and trailingAction',
    (tester) async {
      var selected = 0;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(390, 844)),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: PrismBridge(
              seedColor: const Color(0xFF007AFF),
              brightness: Brightness.light,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: NavigationDock(
                  barHeight: 60,
                  selectedIndex: selected,
                  onSelected: (index) => selected = index,
                  destinations: const [
                    NavigationDockDestination(
                      icon: IconData(0xe88a, fontFamily: 'MaterialIcons'),
                      label: 'Home',
                      badgeCount: 5,
                    ),
                    NavigationDockDestination(
                      glyph: Glyphs.search,
                      label: 'Search',
                      showBadge: true,
                    ),
                  ],
                  trailingAction: const SizedBox(
                    key: ValueKey('trailing-action'),
                    width: 48,
                    height: 48,
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      expect(find.text('5'), findsOneWidget);
      expect(find.byKey(const ValueKey('trailing-action')), findsOneWidget);

      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();
      expect(selected, 1);
    },
  );

  test('LiquidGlassStyle.copyWith updates tint and refraction', () {
    final base = LiquidGlassStyle.pill(
      seededColorScheme(
        seedColor: const Color(0xFF007AFF),
        brightness: Brightness.light,
      ),
    );
    final updated = base.copyWith(
      tint: const Color(0x44FF0000),
      refraction: 30,
      rim: 0.8,
    );

    expect(updated.tint, const Color(0x44FF0000));
    expect(updated.refraction, 30);
    expect(updated.rim, 0.8);
    expect(updated.blur, base.blur);
  });
}
