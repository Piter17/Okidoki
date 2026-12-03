import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:theme_extensions_builder_annotation/theme_extensions_builder_annotation.dart';

part 'glass_surface.g.theme.dart';

@ThemeExtensions(contextAccessorName: 'glassTheme')
class GlassThemeData extends ThemeExtension<GlassThemeData>
    with _$GlassThemeData {
  final double blur;
  final double opacity;
  final double borderOpacity;

  GlassThemeData({
    required this.blur,
    required this.opacity,
    required this.borderOpacity,
  });

  factory GlassThemeData.light() => GlassThemeData(
    blur: 10,
    opacity: 0.6,
    borderOpacity: 0.8,
  );
  factory GlassThemeData.dark() => GlassThemeData(
    blur: 10,
    opacity: 0.18,
    borderOpacity: 0.35,
  );
}

class const GlassSurface({
  super.key,
  final double? blur,
  final double? opacity,
  final double? borderOpacity,
  final double shadowOpacity = 0.35,
  final bool asDialog = false,
  final BorderRadius? borderRadius,
  final EdgeInsetsGeometry? padding,
  final Duration animationDuration = const Duration(milliseconds: 200),
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final effectiveBlur = blur ?? context.glassTheme.blur;
    final effectiveOpacity = opacity ?? context.glassTheme.opacity;
    final effectiveBorderOpacity =
        borderOpacity ?? context.glassTheme.borderOpacity;
    final effectiveBorderRadius =
        borderRadius ??
        (asDialog
            ? BorderRadius.circular(20)
            : BorderRadius.vertical(top: Radius.circular(20)));
    Widget content = AnimatedContainer(
      duration: animationDuration,
      padding: padding,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withValues(
          alpha: effectiveOpacity,
        ),
        borderRadius: effectiveBorderRadius,
        border: Border.all(
          color: Colors.white.withValues(alpha: effectiveBorderOpacity),
          width: 1.2,
        ),
        boxShadow: shadowOpacity <= 0
            ? const []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: shadowOpacity),
                  blurRadius: 40,
                  spreadRadius: -4,
                  offset: const Offset(0, 12),
                ),
              ],
      ),
      child: child,
    );

    if (effectiveBlur > 0) {
      content = BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: effectiveBlur,
          sigmaY: effectiveBlur,
        ),
        child: content,
      );
    }

    return ClipRRect(borderRadius: effectiveBorderRadius, child: content);
  }
}
