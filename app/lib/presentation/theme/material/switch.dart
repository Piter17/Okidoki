import 'package:flutter/material.dart';
import 'package:okidoki/presentation/presentation.dart';

SwitchThemeData getSwitchTheme(
  AccentColors colors,
  SurfaceColors surface,
) {
  Color resolveTrackColor(Set<WidgetState> states) {
    if (states.contains(WidgetState.disabled)) return colors.disabled;
    if (states.contains(WidgetState.selected)) {
      if (states.contains(WidgetState.pressed)) return colors.pressed;
      if (states.contains(WidgetState.focused)) return colors.focused;
      if (states.contains(WidgetState.hovered)) return colors.hover;
      return colors.base;
    }

    if (states.contains(WidgetState.pressed)) return surface.pressed;
    if (states.contains(WidgetState.hovered)) return colors.hover;
    return surface.background;
  }

  Color resolveThumbColor(Set<WidgetState> states) {
    if (states.contains(WidgetState.disabled)) return surface.tone;
    return states.contains(WidgetState.selected)
        ? colors.onBase
        : surface.onSurface;
  }

  Color resolveOutlineColor(Set<WidgetState> states) {
    if (states.contains(WidgetState.disabled)) return colors.disabled;
    if (states.contains(WidgetState.selected)) return colors.border;
    if (states.contains(WidgetState.focused)) return colors.outline;
    return colors.border;
  }

  return SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith(resolveThumbColor),
    trackColor: WidgetStateProperty.resolveWith(resolveTrackColor),
    trackOutlineColor: WidgetStateProperty.resolveWith(resolveOutlineColor),
    overlayColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) return null;
      if (states.contains(WidgetState.pressed)) return colors.pressed;
      if (states.contains(WidgetState.focused)) return colors.focused;
      if (states.contains(WidgetState.hovered)) return colors.hover;
      return null;
    }),
    trackOutlineWidth: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.focused) ? 2 : 1,
    ),
  );
}
