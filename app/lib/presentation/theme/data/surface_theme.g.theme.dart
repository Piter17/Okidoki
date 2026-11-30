// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_element

part of 'surface_theme.dart';

// **************************************************************************
// ThemeGenGenerator
// **************************************************************************

mixin _$SurfaceColors {
  bool get canMerge => true;

  static SurfaceColors? lerp(SurfaceColors? a, SurfaceColors? b, double t) {
    if (identical(a, b)) {
      return a;
    }

    if (a == null) {
      return t == 1.0 ? b : null;
    }

    if (b == null) {
      return t == 0.0 ? a : null;
    }

    return SurfaceColors(
      background: Color.lerp(a.background, b.background, t)!,
      onSurface: Color.lerp(a.onSurface, b.onSurface, t)!,
      onSurfaceVariant: Color.lerp(a.onSurfaceVariant, b.onSurfaceVariant, t)!,
      border: Color.lerp(a.border, b.border, t)!,
      outline: Color.lerp(a.outline, b.outline, t)!,
      tone: Color.lerp(a.tone, b.tone, t)!,
      hover: Color.lerp(a.hover, b.hover, t)!,
      pressed: Color.lerp(a.pressed, b.pressed, t)!,
      focused: Color.lerp(a.focused, b.focused, t)!,
      disabled: Color.lerp(a.disabled, b.disabled, t)!,
      shadowColor: Color.lerp(a.shadowColor, b.shadowColor, t)!,
      shadow: t < 0.5 ? a.shadow : b.shadow,
      borderRadius: BorderRadius.lerp(a.borderRadius, b.borderRadius, t),
      debugLabel: t < 0.5 ? a.debugLabel : b.debugLabel,
    );
  }

  SurfaceColors copyWith({
    Color? background,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? border,
    Color? outline,
    Color? tone,
    Color? hover,
    Color? pressed,
    Color? focused,
    Color? disabled,
    Color? shadowColor,
    List<BoxShadow>? shadow,
    BorderRadius? borderRadius,
    String? debugLabel,
  }) {
    final _this = (this as SurfaceColors);

    return SurfaceColors(
      background: background ?? _this.background,
      onSurface: onSurface ?? _this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? _this.onSurfaceVariant,
      border: border ?? _this.border,
      outline: outline ?? _this.outline,
      tone: tone ?? _this.tone,
      hover: hover ?? _this.hover,
      pressed: pressed ?? _this.pressed,
      focused: focused ?? _this.focused,
      disabled: disabled ?? _this.disabled,
      shadowColor: shadowColor ?? _this.shadowColor,
      shadow: shadow ?? _this.shadow,
      borderRadius: borderRadius ?? _this.borderRadius,
      debugLabel: debugLabel ?? _this.debugLabel,
    );
  }

  SurfaceColors merge(SurfaceColors? other) {
    final _this = (this as SurfaceColors);

    if (other == null || identical(_this, other)) {
      return _this;
    }

    if (!other.canMerge) {
      return other;
    }

    return copyWith(
      background: other.background,
      onSurface: other.onSurface,
      onSurfaceVariant: other.onSurfaceVariant,
      border: other.border,
      outline: other.outline,
      tone: other.tone,
      hover: other.hover,
      pressed: other.pressed,
      focused: other.focused,
      disabled: other.disabled,
      shadowColor: other.shadowColor,
      shadow: other.shadow,
      borderRadius: other.borderRadius,
      debugLabel: other.debugLabel,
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

    final _this = (this as SurfaceColors);
    final _other = (other as SurfaceColors);

    return _other.background == _this.background &&
        _other.onSurface == _this.onSurface &&
        _other.onSurfaceVariant == _this.onSurfaceVariant &&
        _other.border == _this.border &&
        _other.outline == _this.outline &&
        _other.tone == _this.tone &&
        _other.hover == _this.hover &&
        _other.pressed == _this.pressed &&
        _other.focused == _this.focused &&
        _other.disabled == _this.disabled &&
        _other.shadowColor == _this.shadowColor &&
        _other.shadow == _this.shadow &&
        _other.borderRadius == _this.borderRadius &&
        _other.debugLabel == _this.debugLabel;
  }

  @override
  int get hashCode {
    final _this = (this as SurfaceColors);

    return Object.hash(
      runtimeType,
      _this.background,
      _this.onSurface,
      _this.onSurfaceVariant,
      _this.border,
      _this.outline,
      _this.tone,
      _this.hover,
      _this.pressed,
      _this.focused,
      _this.disabled,
      _this.shadowColor,
      _this.shadow,
      _this.borderRadius,
      _this.debugLabel,
    );
  }
}

mixin _$SurfaceTheme {
  bool get canMerge => true;

  static SurfaceTheme? lerp(SurfaceTheme? a, SurfaceTheme? b, double t) {
    if (identical(a, b)) {
      return a;
    }

    if (a == null) {
      return t == 1.0 ? b : null;
    }

    if (b == null) {
      return t == 0.0 ? a : null;
    }

    return SurfaceTheme(
      primary: t < 0.5 ? a.primary : b.primary,
      secondary: t < 0.5 ? a.secondary : b.secondary,
      popup: t < 0.5 ? a.popup : b.popup,
      tonal: t < 0.5 ? a.tonal : b.tonal,
    );
  }

  SurfaceTheme copyWith({
    SurfaceColors? primary,
    SurfaceColors? secondary,
    SurfaceColors? popup,
    SurfaceColors? tonal,
  }) {
    final _this = (this as SurfaceTheme);

    return SurfaceTheme(
      primary: primary ?? _this.primary,
      secondary: secondary ?? _this.secondary,
      popup: popup ?? _this.popup,
      tonal: tonal ?? _this.tonal,
    );
  }

  SurfaceTheme merge(SurfaceTheme? other) {
    final _this = (this as SurfaceTheme);

    if (other == null || identical(_this, other)) {
      return _this;
    }

    if (!other.canMerge) {
      return other;
    }

    return copyWith(
      primary: _this.primary.merge(other.primary),
      secondary: _this.secondary.merge(other.secondary),
      popup: _this.popup.merge(other.popup),
      tonal: _this.tonal.merge(other.tonal),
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

    final _this = (this as SurfaceTheme);
    final _other = (other as SurfaceTheme);

    return _other.primary == _this.primary &&
        _other.secondary == _this.secondary &&
        _other.popup == _this.popup &&
        _other.tonal == _this.tonal;
  }

  @override
  int get hashCode {
    final _this = (this as SurfaceTheme);

    return Object.hash(
      runtimeType,
      _this.primary,
      _this.secondary,
      _this.popup,
      _this.tonal,
    );
  }
}
