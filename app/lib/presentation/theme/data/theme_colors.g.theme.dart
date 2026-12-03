// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_element

part of 'theme_colors.dart';

// **************************************************************************
// ThemeExtensionsGenerator
// **************************************************************************

mixin _$ThemeColors on ThemeExtension<ThemeColors> {
  @override
  ThemeExtension<ThemeColors> copyWith({
    Brightness? brightness,
    SurfaceTheme? surfaces,
    AccentColors? primary,
    AccentColors? secondary,
    AccentColors? danger,
    AccentColors? success,
    AccentColors? warning,
    AccentColors? info,
    Color? borderTranslucent,
  }) {
    final _this = (this as ThemeColors);

    return ThemeColors(
      brightness: brightness ?? _this.brightness,
      surfaces: surfaces ?? _this.surfaces,
      primary: primary ?? _this.primary,
      secondary: secondary ?? _this.secondary,
      danger: danger ?? _this.danger,
      success: success ?? _this.success,
      warning: warning ?? _this.warning,
      info: info ?? _this.info,
      borderTranslucent: borderTranslucent ?? _this.borderTranslucent,
    );
  }

  @override
  ThemeExtension<ThemeColors> lerp(
    ThemeExtension<ThemeColors>? other,
    double t,
  ) {
    if (other is! ThemeColors) {
      return this;
    }

    final _this = (this as ThemeColors);

    return ThemeColors(
      brightness: t < 0.5 ? _this.brightness : other.brightness,
      surfaces: t < 0.5 ? _this.surfaces : other.surfaces,
      primary: t < 0.5 ? _this.primary : other.primary,
      secondary: t < 0.5 ? _this.secondary : other.secondary,
      danger: t < 0.5 ? _this.danger : other.danger,
      success: t < 0.5 ? _this.success : other.success,
      warning: t < 0.5 ? _this.warning : other.warning,
      info: t < 0.5 ? _this.info : other.info,
      borderTranslucent: Color.lerp(
        _this.borderTranslucent,
        other.borderTranslucent,
        t,
      )!,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other.runtimeType != runtimeType) {
      return false;
    }

    final _this = (this as ThemeColors);
    final _other = (other as ThemeColors);

    return _other.brightness == _this.brightness &&
        _other.surfaces == _this.surfaces &&
        _other.primary == _this.primary &&
        _other.secondary == _this.secondary &&
        _other.danger == _this.danger &&
        _other.success == _this.success &&
        _other.warning == _this.warning &&
        _other.info == _this.info &&
        _other.borderTranslucent == _this.borderTranslucent;
  }

  @override
  int get hashCode {
    final _this = (this as ThemeColors);

    return Object.hash(
      runtimeType,
      _this.brightness,
      _this.surfaces,
      _this.primary,
      _this.secondary,
      _this.danger,
      _this.success,
      _this.warning,
      _this.info,
      _this.borderTranslucent,
    );
  }
}

extension ThemeColorsBuildContext on BuildContext {
  ThemeColors get appColors => Theme.of(this).extension<ThemeColors>()!;
}

// **************************************************************************
// ThemeGenGenerator
// **************************************************************************

mixin _$AccentColors {
  bool get canMerge => true;

  static AccentColors? lerp(AccentColors? a, AccentColors? b, double t) {
    if (identical(a, b)) {
      return a;
    }

    if (a == null) {
      return t == 1.0 ? b : null;
    }

    if (b == null) {
      return t == 0.0 ? a : null;
    }

    return AccentColors(
      base: Color.lerp(a.base, b.base, t)!,
      onBase: Color.lerp(a.onBase, b.onBase, t)!,
      hover: Color.lerp(a.hover, b.hover, t)!,
      pressed: Color.lerp(a.pressed, b.pressed, t)!,
      focused: Color.lerp(a.focused, b.focused, t)!,
      disabled: Color.lerp(a.disabled, b.disabled, t)!,
      onDisabled: Color.lerp(a.onDisabled, b.onDisabled, t)!,
      border: Color.lerp(a.border, b.border, t)!,
      outline: Color.lerp(a.outline, b.outline, t)!,
      shadow: t < 0.5 ? a.shadow : b.shadow,
    );
  }

  AccentColors copyWith({
    Color? base,
    Color? onBase,
    Color? hover,
    Color? pressed,
    Color? focused,
    Color? disabled,
    Color? onDisabled,
    Color? border,
    Color? outline,
    List<BoxShadow>? shadow,
  }) {
    final _this = (this as AccentColors);

    return AccentColors(
      base: base ?? _this.base,
      onBase: onBase ?? _this.onBase,
      hover: hover ?? _this.hover,
      pressed: pressed ?? _this.pressed,
      focused: focused ?? _this.focused,
      disabled: disabled ?? _this.disabled,
      onDisabled: onDisabled ?? _this.onDisabled,
      border: border ?? _this.border,
      outline: outline ?? _this.outline,
      shadow: shadow ?? _this.shadow,
    );
  }

  AccentColors merge(AccentColors? other) {
    final _this = (this as AccentColors);

    if (other == null || identical(_this, other)) {
      return _this;
    }

    if (!other.canMerge) {
      return other;
    }

    return copyWith(
      base: other.base,
      onBase: other.onBase,
      hover: other.hover,
      pressed: other.pressed,
      focused: other.focused,
      disabled: other.disabled,
      onDisabled: other.onDisabled,
      border: other.border,
      outline: other.outline,
      shadow: other.shadow,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other.runtimeType != runtimeType) {
      return false;
    }

    final _this = (this as AccentColors);
    final _other = (other as AccentColors);

    return _other.base == _this.base &&
        _other.onBase == _this.onBase &&
        _other.hover == _this.hover &&
        _other.pressed == _this.pressed &&
        _other.focused == _this.focused &&
        _other.disabled == _this.disabled &&
        _other.onDisabled == _this.onDisabled &&
        _other.border == _this.border &&
        _other.outline == _this.outline &&
        _other.shadow == _this.shadow;
  }

  @override
  int get hashCode {
    final _this = (this as AccentColors);

    return Object.hash(
      runtimeType,
      _this.base,
      _this.onBase,
      _this.hover,
      _this.pressed,
      _this.focused,
      _this.disabled,
      _this.onDisabled,
      _this.border,
      _this.outline,
      _this.shadow,
    );
  }
}
