import 'package:flutter/foundation.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:theme_extensions_builder_annotation/theme_extensions_builder_annotation.dart';

part 'theme_colors.g.theme.dart';

const _transparent = Color(0x00000000);
const _white = Color(0xffffffff);
const _black = Color(0xff000000);

enum AccentStyle { primary, secondary, success, info, warning, danger }

@ThemeGen()
class AccentColors
    with DiagnosticableTreeMixin, _$AccentColors {
  final Color base;
  final Color onBase;
  final Color hover;
  final Color pressed;
  final Color focused;
  final Color disabled;
  final Color onDisabled;
  final Color border;
  final Color outline;
  final List<BoxShadow> shadow;

  new({
    required this.base,
    required this.onBase,
    required this.hover,
    required this.pressed,
    required this.focused,
    required this.disabled,
    required this.onDisabled,
    required this.border,
    required this.outline,
    required this.shadow,
  });

  factory generate(Color color) {
    final onBase = ColorContrast.bestForeground(color);
    final shadowColor = color.isDark
        ? _black.withValues(alpha: 0.3)
        : _black.withValues(alpha: 0.1);

    return AccentColors(
      base: color,
      onBase: onBase,
      hover: color.relight(.1, .08),
      pressed: color.relight(.16, .14),
      focused: color.relight(.12, .1),
      disabled: color.desaturate(.25).withValues(alpha: .35),
      onDisabled: onBase.withValues(alpha: .45),
      border: onBase.withValues(alpha: .2),
      outline: onBase.withValues(alpha: .3),
      shadow: [
        BoxShadow(
          color: shadowColor,
          blurRadius: 15,
          spreadRadius: 1,
        ),
      ],
    );
  }
}

@ThemeExtensions(contextAccessorName: 'appColors')
class ThemeColors extends ThemeExtension<ThemeColors> with _$ThemeColors {
  new({
    required this.brightness,
    required this.surfaces,
    required this.primary,
    required this.secondary,
    required this.danger,
    required this.success,
    required this.warning,
    required this.info,
    required this.borderTranslucent,
  });

  final Brightness brightness;
  final SurfaceTheme surfaces;
  final AccentColors primary;
  final AccentColors secondary;
  final AccentColors danger;
  final AccentColors success;
  final AccentColors warning;
  final AccentColors info;
  final Color borderTranslucent;

  @ignore
  final Color white = _white;
  @ignore
  final Color black = _black;
  @ignore
  final Color transparent = _transparent;

  factory fromConfig({
    required Color primaryColor,
    required Color backgroundColor,
    required double transparency,
  }) {
    return ThemeColors(
      brightness: backgroundColor.brightness,
      surfaces: SurfaceTheme.generate(backgroundColor),
      primary: AccentColors.generate(primaryColor),
      secondary: AccentColors.generate(primaryColor.lighten(.3)),
      danger: AccentColors.generate(const Color(0xFFD32F2F)),
      success: AccentColors.generate(const Color(0xFF388E3C)),
      warning: AccentColors.generate(const Color(0xFFFBC02D)),
      info: AccentColors.generate(const Color(0xFF1976D2)),
      borderTranslucent: _black.withValues(alpha: transparency),
    );
  }

  AccentColors getAccent(AccentStyle accent) => switch (accent) {
    .primary => primary,
    .secondary => secondary,
    .success => success,
    .info => info,
    .warning => warning,
    .danger => danger,
  };
}

extension ColorContrast on Color {
  static Color bestForeground(Color color) =>
      contrastRatio(color, _white) >= contrastRatio(color, _black)
      ? _white
      : _black;

  static double contrastRatio(Color first, Color second) {
    final lighter = first.computeLuminance().clamp(
      0.0,
      1.0,
    );
    final darker = second.computeLuminance().clamp(
      0.0,
      1.0,
    );
    final maximum = lighter > darker ? lighter : darker;
    final minimum = lighter > darker ? darker : lighter;
    return (maximum + .05) / (minimum + .05);
  }
}

extension ColorX on Color {
  bool get isDark => computeLuminance() < .5;
  Brightness get brightness => isDark ? .dark : .light;

  Color relight(double sub, double add) => isDark ? lighten(add) : darken(sub);

  Color withTransparency(double dark, double light) =>
      withValues(alpha: isDark ? dark : light);

  Color lighten(double amount) {
    final hsl = HSLColor.fromColor(this);
    final lightened = hsl.withLightness(
      (hsl.lightness + amount).clamp(0.0, 1.0),
    );
    return lightened.toColor();
  }

  Color darken(double amount) {
    final hsl = HSLColor.fromColor(this);
    final darkened = hsl.withLightness(
      (hsl.lightness - amount).clamp(0.0, 1.0),
    );
    return darkened.toColor();
  }

  Color desaturate(double amount) {
    final hsl = HSLColor.fromColor(this);
    final desaturated = hsl.withSaturation(
      (hsl.saturation - amount).clamp(0.0, 1.0),
    );
    return desaturated.toColor();
  }
}
