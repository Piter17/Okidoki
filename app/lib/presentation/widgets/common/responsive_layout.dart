import 'package:flutter/widgets.dart';
import 'package:okidoki/utils/device_utilis.dart';

typedef LayoutChangedCallback = void Function(
  LayoutType oldLayout,
  LayoutType newLayout,
);

typedef AdaptiveBuilder = Widget Function(
  BuildContext context,
  LayoutType layoutType,
  bool usesTouchInput,
  BoxConstraints constraints,
);

// enum Orientation {
//   landscape,
//   portrait;

//   static Orientation fromConstraints(BoxConstraints constraints) =>
//       constraints.maxWidth > constraints.maxHeight ? .landscape : .portrait;
// }

enum LayoutType {
  phone,
  tablet,
  desktop;

  bool operator <(LayoutType other) => index < other.index;
  bool operator >(LayoutType other) => index > other.index;
  bool operator <=(LayoutType other) => index <= other.index;
  bool operator >=(LayoutType other) => index >= other.index;

  static LayoutType fromWidth(double width) => switch (width) {
    < 500 => LayoutType.phone,
    < 800 => LayoutType.tablet,
    _ => LayoutType.desktop,
  };

  static LayoutType fromConstraints(BoxConstraints constraints) =>
      fromWidth(constraints.maxWidth);

  static LayoutType fromContext(BuildContext context) =>
      fromWidth(MediaQuery.sizeOf(context).width);
}

class ResponsiveLayout extends StatefulWidget {
  final AdaptiveBuilder builder;
  final LayoutChangedCallback? layoutChangedCallback;

  const ResponsiveLayout({
    super.key,
    required this.builder,
    this.layoutChangedCallback,
  });

  @override
  State<ResponsiveLayout> createState() => ResponsiveLayoutState();
}

class ResponsiveLayoutState extends State<ResponsiveLayout> {
  LayoutType? lastLayout;

  void _layoutChanged(LayoutType oldLayout, LayoutType newLayout) {
    widget.layoutChangedCallback?.call(oldLayout, newLayout);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final newLayout = LayoutType.fromConstraints(constraints);
        final previousLayout = lastLayout;
        if (previousLayout != null && previousLayout != newLayout) {
          _layoutChanged(previousLayout, newLayout);
        }
        lastLayout = newLayout;

        return widget.builder(
          context,
          newLayout,
          DeviceUtils.usesTouchInput,
          constraints,
        );
      },
    );
  }
}
