import 'package:flutter/material.dart' as m;
import 'package:flutter/rendering.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';

export 'package:okidoki/presentation/theme/data/typography.dart'
    show TextStyleExtensions;

class const ThemeManager({
  super.key,
  required final Widget child,
}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<ThemeManager> createState() => ThemeManagerState();
}

class ThemeManagerState extends ConsumerState<ThemeManager> {
  late ThemeFonts fonts;
  late ThemeColors colors;
  late MarkdownStyleSheet markdownStyleSheet;
  late Brightness brightness;

  @override
  Widget build(BuildContext context) {
    final themeSettings = ref.watch(currentThemeProvider);

    colors = ThemeColors.fromConfig(
      primaryColor: themeSettings.primaryColor,
      backgroundColor: themeSettings.backgroundColor,
      transparency: 0.2,
    );

    final fonts = ThemeFonts(colors);
    final values = Values(LayoutType.fromContext(context) == LayoutType.phone);
    return ThemeValues(
      colors: colors,
      fonts: fonts,
      values: values,
      markdownStyleSheet: fonts.getMarkdownStyle(),
      child: Builder(
        builder: (context) => Theme(
          data: getTheme(context, fonts, colors, values),
          child: widget.child,
        ),
      ),
    );
  }
}

class ThemeValues extends InheritedWidget {
  const ThemeValues({
    super.key,
    required this.fonts,
    required this.colors,
    required this.values,
    required this.markdownStyleSheet,
    required super.child,
  });

  final ThemeFonts fonts;
  final ThemeColors colors;
  final Values values;

  ThemeFonts get f => fonts;
  ThemeColors get c => colors;
  Values get v => values;

  final MarkdownStyleSheet markdownStyleSheet;
  static ThemeValues of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ThemeValues>()!;

  @override
  bool updateShouldNotify(covariant ThemeValues oldWidget) {
    return oldWidget.fonts != fonts ||
        oldWidget.colors != colors ||
        oldWidget.values != values ||
        oldWidget.markdownStyleSheet != markdownStyleSheet;
  }
}

ThemeData getTheme(
  BuildContext context,
  ThemeFonts fonts,
  ThemeColors colors,
  Values values,
) {
  final primarySurface = colors.surfaces.primary;
  final colorScheme =
      m.ColorScheme.fromSeed(
        seedColor: colors.primary.base,
        brightness: colors.brightness,
        dynamicSchemeVariant: .vibrant,
      ).copyWith(
        primary: colors.primary.base,
        onPrimary: colors.primary.onBase,
        primaryContainer: colors.primary.hover,
        onPrimaryContainer: colors.primary.onBase,
        secondary: colors.secondary.base,
        onSecondary: colors.secondary.onBase,
        secondaryContainer: colors.secondary.hover,
        onSecondaryContainer: colors.secondary.onBase,
        error: colors.danger.base,
        onError: colors.danger.onBase,
        errorContainer: colors.danger.hover,
        onErrorContainer: colors.danger.onBase,
        surface: primarySurface.background,
        onSurface: primarySurface.onSurface,
        surfaceContainerLowest: primarySurface.background,
        surfaceContainerLow: colors.surfaces.secondary.background,
        surfaceContainer: colors.surfaces.secondary.background,
        surfaceContainerHigh: colors.surfaces.popup.background,
        surfaceContainerHighest: colors.surfaces.tonal.background,
        onSurfaceVariant: primarySurface.onSurfaceVariant,
        outline: primarySurface.outline,
        outlineVariant: primarySurface.border,
      );
  final data = ThemeData(
    colorScheme: colorScheme,
    fontFamily: FontFamily.redHatDisplay,
    scaffoldBackgroundColor: primarySurface.background,
    useMaterial3: true,
    textTheme: m.TextTheme(
      // textEdit
      bodyLarge: fonts.bodyStronger,
    ),
    // switchTheme: switchStyle(context),
    // sliderTheme: sliderStyle(context),
    // dividerTheme: divider(context),
    // toggleButtonsTheme: ToggleButtonsThemeData(
    //   borderColor: colors.transparent,
    // ),
    // switchTheme: getSwitchTheme(palette),
    // inputDecorationTheme: getInputDecoration(palette, values),
    filledButtonTheme: ThemeButtons.getFilledButtonTheme(
      fonts,
      colors.primary,
      values,
    ),

    // outlinedButtonTheme: ThemeButtons.getOutlinedButtonTheme(colors),
    textButtonTheme: ThemeButtons.getTextButtonTheme(
      fonts,
      colors.primary,
      values,
    ),
    // dialogTheme: .new(backgroundColor: colors.surfaces.popup.background),
    // bottomSheetTheme: .new(
    //   backgroundColor: colors.surfaces.popup.background,
    // ),
    extensions: [
      colors,
      switch (colors.brightness) {
        Brightness.dark => GlassThemeData.dark(),
        Brightness.light => GlassThemeData.light(),
      },
    ],
  );
  return data;
}

extension ContextThemeX on BuildContext {
  ThemeValues get _t => ThemeValues.of(this);
  ThemeFonts get fonts => _t.fonts;
  Values get values => _t.values;

  SurfaceColors get palette =>
      SurfaceScope.maybeOf(this) ?? appColors.surfaces.primary;

  Axis get flexDirection {
    final direction = findAncestorRenderObjectOfType<RenderFlex>()?.direction;

    if (direction == null) {
      throw "Missing RenderFlex parrent.";
    }

    return direction;
  }
}
