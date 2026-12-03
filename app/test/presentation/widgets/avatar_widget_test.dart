import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:okidoki/core/core.dart';
import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/presentation/presentation.dart';

void main() {
  testWidgets('CircleImage remains inside constrained dimensions', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        const SizedBox(
          width: 30,
          height: 24,
          child: CircleImage(
            diameter: 40,
            fallback: ColoredBox(color: Colors.red),
          ),
        ),
      ),
    );

    expect(tester.getSize(find.byType(ClipOval)), const Size(24, 24));
    expect(tester.takeException(), isNull);
  });

  testWidgets('UserTile reveals glass only when highlighted', (tester) async {
    await tester.pumpWidget(
      _testApp(
        SizedBox(
          width: 240,
          child: UserTile(user: UserProfile.fake(1), onTap: () {}),
        ),
      ),
    );

    var glass = tester.widget<GlassSurface>(find.byType(GlassSurface));
    expect(glass.opacity, 0);
    expect(tester.takeException(), isNull);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: tester.getCenter(find.byType(UserTile)));
    await tester.pump();

    glass = tester.widget<GlassSurface>(find.byType(GlassSurface));
    expect(glass.opacity, 0.16);

    await gesture.removePointer();
  });

  testWidgets('UserBottomBar fits a narrow navigation pane', (tester) async {
    await tester.pumpWidget(
      _testApp(
        SizedBox(
          width: 190,
          child: UserBottomBar(
            user: UserProfile.fake(2),
            onProfileTap: () {},
          ),
        ),
      ),
    );

    expect(find.byType(UserBottomBar), findsOneWidget);
    expect(find.byType(AvatarStatusBadge), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('UserTile skeleton keeps the regular tile dimensions', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        SizedBox(
          width: 240,
          child: UserTile.skeleton(),
        ),
      ),
    );

    expect(
      tester.getSize(find.byType(UserTile)),
      const Size(240, 48),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('navigator item renders selection and notification badge', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        const DMIcon(unreadItems: 99, isSelected: true),
      ),
    );

    expect(find.text('99'), findsOneWidget);
    final indicator = find.descendant(
      of: find.byType(SelectedGuildIndicator),
      matching: find.byType(AnimatedContainer),
    );
    expect(
      tester.getSize(
        indicator,
      ),
      const Size(4, 24),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('ImagePicker displays selected memory image', (tester) async {
    final content = FileContent(
      content: Uint8List.fromList([1, 2, 3]),
      contentType: 'image/png',
      fileName: 'avatar.png',
    );

    await tester.pumpWidget(
      _testApp(
        ImagePicker(
          value: content,
          diameter: 80,
        ),
      ),
    );

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.image, isA<MemoryImage>());
    expect(tester.takeException(), isNull);
  });
}

Widget _testApp(Widget child) {
  final colors = ThemeColors.fromConfig(
    primaryColor: const Color(0xFF005FCC),
    backgroundColor: const Color(0xFF202124),
    transparency: 0.2,
  );
  final fonts = ThemeFonts(colors);

  return MaterialApp(
    theme: ThemeData(
      extensions: [
        colors,
        GlassThemeData.dark(),
      ],
    ),
    localizationsDelegates: S.localizationsDelegates,
    supportedLocales: S.supportedLocales,
    locale: const Locale('en'),
    home: ThemeValues(
      colors: colors,
      fonts: fonts,
      values: Values(LayoutType.desktop, false),
      markdownStyleSheet: fonts.getMarkdownStyle(),
      child: Scaffold(
        body: Center(child: child),
      ),
    ),
  );
}
