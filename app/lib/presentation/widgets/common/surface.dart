import 'package:okidoki/presentation/presentation.dart';

class const Surface({
  super.key,
  final SurfaceThemes variant = .primary,
  final BorderRadius? borderRadius,
  final AlignmentGeometry? alignment,
  final EdgeInsetsGeometry? padding,
  final bool isAntiAlias = true,
  final BoxDecoration? decoration,
  final BoxDecoration? foregroundDecoration,
  final BoxConstraints? constraints,
  final EdgeInsetsGeometry? margin,
  final Matrix4? transform,
  final AlignmentGeometry? transformAlignment,
  final Clip clipBehavior = .none,
  final double? width,
  final double? height,
  final Widget? child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final surfaceColors = context.appColors.surfaces.get(variant);
    final colors = decoration?.color == null
        ? surfaceColors
        : SurfaceColors.generate(
            decoration!.color!,
            borderRadius: borderRadius ?? surfaceColors.borderRadius,
            debugLabel: surfaceColors.debugLabel,
          );
    final baseDecoration = BoxDecoration(
      color: colors.background,
      borderRadius: borderRadius ?? colors.borderRadius,
      boxShadow: colors.shadow,
    );
    final effectiveDecoration = baseDecoration
        .merge(decoration)
        .copyWith(
          borderRadius:
              borderRadius ?? decoration?.borderRadius ?? colors.borderRadius,
        );
    final localColorScheme = Theme.of(context).colorScheme.copyWith(
      surface: colors.background,
      onSurface: colors.onSurface,
      onSurfaceVariant: colors.onSurfaceVariant,
      surfaceContainerLowest: colors.background,
      surfaceContainerLow: colors.background,
      surfaceContainer: colors.tone,
      surfaceContainerHigh: colors.tone,
      surfaceContainerHighest: colors.tone,
      outline: colors.outline,
      outlineVariant: colors.border,
    );

    return Theme(
      data: Theme.of(context).copyWith(colorScheme: localColorScheme),
      child: SurfaceScope(
        colors: colors,
        child: Container(
          alignment: alignment,
          padding: padding,
          isAntiAlias: isAntiAlias,
          decoration: effectiveDecoration,
          foregroundDecoration: foregroundDecoration,
          constraints: constraints,
          margin: margin,
          transform: transform,
          transformAlignment: transformAlignment,
          clipBehavior: clipBehavior,
          width: width,
          height: height,
          child: child == null
              ? null
              : IconTheme.merge(
                  data: IconThemeData(color: colors.onSurface),
                  child: DefaultTextStyle.merge(
                    style: TextStyle(color: colors.onSurface),
                    child: child!,
                  ),
                ),
        ),
      ),
    );
  }
}

extension on BoxDecoration {
  BoxDecoration merge(BoxDecoration? other) {
    if (other == null) {
      return this;
    }

    return copyWith(
      color: other.color,
      image: other.image,
      border: other.border,
      borderRadius: other.borderRadius,
      boxShadow: other.boxShadow,
      gradient: other.gradient,
      backgroundBlendMode: other.backgroundBlendMode,
      shape: other.shape,
    );
  }
}
