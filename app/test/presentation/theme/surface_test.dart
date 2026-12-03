import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:okidoki/presentation/presentation.dart';

void main() {
  group('Surface', () {
    testWidgets('provides its colors to descendants and local Theme', (
      tester,
    ) async {
      final appColors = ThemeColors.fromConfig(
        primaryColor: const Color(0xFF005FCC),
        backgroundColor: const Color(0xFF202124),
        transparency: .2,
      );
      late SurfaceColors scopedColors;
      late SurfaceColors palette;
      late Color textColor;
      late Color iconColor;
      late Color schemeSurface;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: [appColors]),
          home: Surface(
            variant: .popup,
            child: Builder(
              builder: (context) {
                scopedColors = context.surfaceColors;
                palette = context.palette;
                textColor = DefaultTextStyle.of(context).style.color!;
                iconColor = IconTheme.of(context).color!;
                schemeSurface = Theme.of(context).colorScheme.surface;
                return const Text('Surface child');
              },
            ),
          ),
        ),
      );

      expect(scopedColors, same(appColors.surfaces.popup));
      expect(palette, same(scopedColors));
      expect(textColor, appColors.surfaces.popup.onSurface);
      expect(iconColor, appColors.surfaces.popup.onSurface);
      expect(schemeSurface, appColors.surfaces.popup.background);
    });

    testWidgets('derives descendant contrast when decoration changes color', (
      tester,
    ) async {
      final appColors = ThemeColors.fromConfig(
        primaryColor: const Color(0xFF005FCC),
        backgroundColor: const Color(0xFF202124),
        transparency: .2,
      );
      const overrideColor = Color(0xFFFFE04B);
      const overrideRadius = BorderRadius.all(Radius.circular(24));
      late SurfaceColors scopedColors;
      late TextStyle textStyle;
      late Container container;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: [appColors]),
          home: Surface(
            borderRadius: overrideRadius,
            decoration: const BoxDecoration(
              color: overrideColor,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            child: Builder(
              builder: (context) {
                scopedColors = context.surfaceColors;
                textStyle = DefaultTextStyle.of(context).style;
                container = context.findAncestorWidgetOfExactType<Container>()!;
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(scopedColors.background, overrideColor);
      expect(scopedColors.onSurface, Colors.black);
      expect(textStyle.color, scopedColors.onSurface);
      expect(
        (container.decoration as BoxDecoration).color,
        overrideColor,
      );
      expect(
        (container.decoration as BoxDecoration).borderRadius,
        overrideRadius,
      );
    });
  });

  group('ColorContrast', () {
    test('selects a readable foreground for dark and light colors', () {
      const dark = Color(0xFF101010);
      const light = Color(0xFFFFE04B);

      expect(ColorContrast.bestForeground(dark), Colors.white);
      expect(ColorContrast.bestForeground(light), Colors.black);
      expect(ColorContrast.contrastRatio(dark, Colors.white), greaterThan(4.5));
      expect(
        ColorContrast.contrastRatio(light, Colors.black),
        greaterThan(4.5),
      );
    });
  });

  testWidgets('showcase page renders every surface and button variant', (
    tester,
  ) async {
    final appColors = ThemeColors.fromConfig(
      primaryColor: const Color(0xFF005FCC),
      backgroundColor: const Color(0xFF202124),
      transparency: .2,
    );
    final fonts = ThemeFonts(appColors);
    final values = Values(LayoutType.desktop, false);

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [appColors]),
        home: ThemeValues(
          colors: appColors,
          fonts: fonts,
          values: values,
          markdownStyleSheet: fonts.getMarkdownStyle(),
          child: const Scaffold(body: TestSurfacesPage()),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    for (final role in SurfaceThemes.values) {
      expect(find.text(role.name), findsOneWidget);
    }
    expect(find.text('Primary'), findsNWidgets(SurfaceThemes.values.length));
    expect(find.text('Secondary'), findsNWidgets(SurfaceThemes.values.length));
    expect(find.text('Text'), findsNWidgets(SurfaceThemes.values.length));
    expect(find.text('Radio'), findsNWidgets(SurfaceThemes.values.length));
    expect(
      find.text('Radio active'),
      findsNWidgets(SurfaceThemes.values.length),
    );
  });
}
