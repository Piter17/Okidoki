import 'package:flutter_test/flutter_test.dart';
import 'package:okidoki/presentation/theme/data/values.dart';
import 'package:okidoki/presentation/widgets/common/responsive_layout.dart';

void main() {
  test(
    'uses layout type to calculate framed page width and horizontal gap',
    () {
      final phone = Values(LayoutType.phone, false);
      final tablet = Values(LayoutType.tablet, false);
      final desktop = Values(LayoutType.desktop, false);

      expect(phone.framedPageMaxWidth, 460);
      expect(phone.framedPageHorizontalPadding, 20);
      expect(tablet.framedPageMaxWidth, 460);
      expect(tablet.framedPageHorizontalPadding, 40);
      expect(desktop.framedPageMaxWidth, 520);
      expect(desktop.framedPageHorizontalPadding, 56);
    },
  );

  test('uses input type independently to calculate touch spacing', () {
    final touchDesktop = Values(LayoutType.desktop, true);
    final mouseDesktop = Values(LayoutType.desktop, false);

    expect(touchDesktop.usesTouchInput, isTrue);
    expect(mouseDesktop.usesTouchInput, isFalse);
    expect(touchDesktop.framedPageVerticalPadding, 24);
    expect(mouseDesktop.framedPageVerticalPadding, 40);
    expect(touchDesktop.framedPagePanelPadding, 24);
    expect(mouseDesktop.framedPagePanelPadding, 32);
    expect(touchDesktop.framedPagePanelRadius, 24);
    expect(mouseDesktop.framedPagePanelRadius, 28);
  });
}
