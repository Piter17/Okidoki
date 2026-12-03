import 'package:flutter/material.dart' show Colors;
import 'package:flutter/foundation.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:theme_extensions_builder_annotation/theme_extensions_builder_annotation.dart';

part 'surface_theme.g.theme.dart';

enum SurfaceThemes {
  primary,
  secondary,
  popup,
  tonal,
}

@ThemeGen()
class SurfaceColors with DiagnosticableTreeMixin, _$SurfaceColors {
  final Color background;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color border;
  final Color outline;
  final Color tone;
  final Color hover;
  final Color pressed;
  final Color focused;
  final Color disabled;
  final Color shadowColor;
  final List<BoxShadow> shadow;
  final BorderRadius? borderRadius;
  final String? debugLabel;

  new({
    required this.background,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.border,
    required this.outline,
    required this.tone,
    required this.hover,
    required this.pressed,
    required this.focused,
    required this.disabled,
    required this.shadowColor,
    required this.shadow,
    this.borderRadius,
    this.debugLabel,
  });

  factory generate(
    Color background, {
    BorderRadius? borderRadius,
    String? debugLabel,
  }) {
    final onSurface = ColorContrast.bestForeground(background);
    final shadowColor = background.isDark
        ? Colors.black.withValues(alpha: 0.3)
        : Colors.black.withValues(alpha: 0.1);

    return SurfaceColors(
      background: background,
      onSurface: onSurface,
      onSurfaceVariant: onSurface.withValues(alpha: .72),
      border: onSurface.withValues(alpha: .2),
      outline: onSurface.withValues(alpha: .3),
      tone: background.relight(.2, .16),
      hover: background.relight(.12, .1),
      pressed: background.relight(.18, .15),
      focused: background.relight(.15, .12),
      disabled: background.relight(.05, .05),
      shadowColor: shadowColor,
      shadow: [
        BoxShadow(
          color: shadowColor,
          blurRadius: 15,
          spreadRadius: 1,
        ),
      ],
      borderRadius: borderRadius,
      debugLabel: debugLabel,
    );
  }

  Color getHover(bool isHover) => isHover ? hover : Colors.transparent;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(StringProperty('debugLabel', debugLabel));
  }
}

@ThemeGen()
class SurfaceTheme with _$SurfaceTheme {
  final SurfaceColors primary;
  final SurfaceColors secondary;
  final SurfaceColors popup;
  final SurfaceColors tonal;

  new({
    required this.primary,
    required this.secondary,
    required this.popup,
    required this.tonal,
  });

  factory generate(Color background) => SurfaceTheme(
    primary: SurfaceColors.generate(
      background,
      debugLabel: SurfaceThemes.primary.name,
    ),
    secondary: SurfaceColors.generate(
      background.relight(.2, .1),
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      debugLabel: SurfaceThemes.secondary.name,
    ),
    popup: SurfaceColors.generate(
      background.relight(.1, .2),
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      debugLabel: SurfaceThemes.popup.name,
    ),
    tonal: SurfaceColors.generate(
      background.relight(.15, .15),
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      debugLabel: SurfaceThemes.tonal.name,
    ),
  );

  SurfaceColors get(SurfaceThemes variant) => switch (variant) {
    .primary => primary,
    .secondary => secondary,
    .popup => popup,
    .tonal => tonal,
  };
}

class SurfaceScope extends InheritedWidget {
  const SurfaceScope({
    super.key,
    required this.colors,
    required super.child,
  });

  final SurfaceColors colors;

  static SurfaceColors? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SurfaceScope>()?.colors;

  static SurfaceColors of(BuildContext context) =>
      maybeOf(context) ??
      (throw FlutterError('No SurfaceScope found in context.'));

  @override
  bool updateShouldNotify(SurfaceScope oldWidget) => colors != oldWidget.colors;
}

extension SurfaceContext on BuildContext {
  SurfaceColors get surfaceColors => SurfaceScope.of(this);
}
