import 'package:okidoki/presentation/presentation.dart';

typedef InteractiveSurfaceBuilder = Widget Function(
  BuildContext context,
  bool isHighlighted,
  Widget child,
);

class InteractiveSurface extends StatefulWidget {
  const InteractiveSurface({
    super.key,
    required this.child,
    this.builder,
    this.onTap,
    this.onSecondaryTap,
    this.onLongPress,
    this.onMiddleClick,
    this.onHighlightChanged,
    this.borderRadius = BorderRadius.zero,
    this.tooltip,
  });

  final Widget child;
  final InteractiveSurfaceBuilder? builder;
  final VoidCallback? onTap;
  final VoidCallback? onSecondaryTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onMiddleClick;
  final ValueChanged<bool>? onHighlightChanged;
  final BorderRadius borderRadius;
  final String? tooltip;

  @override
  State<InteractiveSurface> createState() => _InteractiveSurfaceState();
}

class _InteractiveSurfaceState extends State<InteractiveSurface> {
  bool _isHovered = false;
  bool _isFocused = false;

  bool get _isHighlighted => _isHovered || _isFocused;

  void _setHovered(bool value) {
    if (_isHovered == value) {
      return;
    }
    final wasHighlighted = _isHighlighted;
    setState(() => _isHovered = value);
    _notifyHighlightChanged(wasHighlighted);
  }

  void _setFocused(bool value) {
    if (_isFocused == value) {
      return;
    }
    final wasHighlighted = _isHighlighted;
    setState(() => _isFocused = value);
    _notifyHighlightChanged(wasHighlighted);
  }

  void _notifyHighlightChanged(bool wasHighlighted) {
    if (wasHighlighted != _isHighlighted) {
      widget.onHighlightChanged?.call(_isHighlighted);
    }
  }

  @override
  Widget build(BuildContext context) {
    final child =
        widget.builder?.call(
          context,
          _isHighlighted,
          widget.child,
        ) ??
        widget.child;

    final interactive = InkWell(
      borderRadius: widget.borderRadius,
      onTap: widget.onTap,
      onSecondaryTap: widget.onSecondaryTap,
      onLongPress: widget.onLongPress,
      onHover: _setHovered,
      onFocusChange: _setFocused,
      mouseCursor: widget.onTap == null
          ? SystemMouseCursors.basic
          : SystemMouseCursors.click,
      child: child,
    );

    final withMiddleClick = widget.onMiddleClick == null
        ? interactive
        : InputDetector(
            onMiddleClick: widget.onMiddleClick,
            child: interactive,
          );

    return widget.tooltip == null
        ? withMiddleClick
        : Tooltip(message: widget.tooltip!, child: withMiddleClick);
  }
}
