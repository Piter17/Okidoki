import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:okidoki/presentation/widgets/common/responsive_layout.dart';
import 'package:okidoki/utils/device_utilis.dart';

void main() {
  testWidgets('uses shared layout breakpoints and parent constraints', (
    tester,
  ) async {
    const key = Key('responsive-layout');
    final layoutChanges = <(LayoutType, LayoutType)>[];

    Widget layoutAt(double width) => Directionality(
      textDirection: TextDirection.ltr,
      child: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: width,
          child: ResponsiveLayout(
            key: key,
            layoutChangedCallback: (oldLayout, newLayout) {
              layoutChanges.add((oldLayout, newLayout));
            },
            builder: (context, layout, usesTouchInput, constraints) =>
                Text('${layout.name}:${constraints.maxWidth}'),
          ),
        ),
      ),
    );

    await tester.pumpWidget(layoutAt(499));
    expect(find.text('phone:499.0'), findsOneWidget);

    await tester.pumpWidget(layoutAt(500));
    expect(find.text('tablet:500.0'), findsOneWidget);

    await tester.pumpWidget(layoutAt(799));
    expect(find.text('tablet:799.0'), findsOneWidget);

    await tester.pumpWidget(layoutAt(800));
    expect(find.text('desktop:800.0'), findsOneWidget);

    expect(
      layoutChanges,
      [
        (LayoutType.phone, LayoutType.tablet),
        (LayoutType.tablet, LayoutType.desktop),
      ],
    );
  });

  testWidgets('reports touch input independently of layout width', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: ResponsiveLayout(
            builder: _buildTouchInputLabel,
          ),
        ),
      );

      expect(find.text('touch'), findsOneWidget);
      expect(DeviceUtils.usesTouchInput, isTrue);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });
}

Widget _buildTouchInputLabel(
  BuildContext context,
  LayoutType layout,
  bool usesTouchInput,
  BoxConstraints constraints,
) => Text(usesTouchInput ? 'touch' : 'mouse');
