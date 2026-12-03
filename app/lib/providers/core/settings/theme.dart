import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme.g.dart';

class const ThemeSettings({
  required final Brightness brightness,
  required final bool isBrightnessSetByUser,
  required final Color primaryColor,
  required final bool isColorSetByUser,
  required final Color backgroundColor,
  required final double transparency,
}) {
  static const defaultPrimaryColor = Color(0xff0d6efd);
  static const defaultTransparency = 0.2;
  static const darkBackgroundColor = Color(0xff212529);
  static const lightBackgroundColor = Color(0xffdee2e6);
  static const redPrimaryColor = Color(0xff7d0340);
  static const greenPrimaryColor = Color(0xff78ed78);

  static const primaryColors = <Color>[
    redPrimaryColor,
    greenPrimaryColor,
    defaultPrimaryColor,
  ];

  factory ThemeSettings.fromBrightness({
    required Brightness brightness,
    required bool isBrightnessSetByUser,
    Color primaryColor = defaultPrimaryColor,
    bool isColorSetByUser = false,
    Color? backgroundColor,
    double transparency = defaultTransparency,
  }) {
    return ThemeSettings(
      brightness: brightness,
      isBrightnessSetByUser: isBrightnessSetByUser,
      primaryColor: primaryColor,
      isColorSetByUser: isColorSetByUser,
      backgroundColor:
          backgroundColor ??
          (brightness == Brightness.dark
              ? darkBackgroundColor
              : lightBackgroundColor),
      transparency: transparency,
    );
  }
}

@riverpod
class CurrentTheme extends _$CurrentTheme {
  static const defaultPrimaryColor = ThemeSettings.defaultPrimaryColor;

  @override
  ThemeSettings build() {
    final settings = ref.watch(appSettingsProvider);
    final systemSettings = ref.watch(systemSettingsProvider);
    final brightness = settings.brightness ?? systemSettings.brightness;
    return ThemeSettings.fromBrightness(
      brightness: brightness,
      isBrightnessSetByUser: settings.brightness != null,
      primaryColor: settings.color ?? ThemeSettings.defaultPrimaryColor,
      isColorSetByUser: settings.color != null,
    );
  }

  Future<void> setBrightness(Brightness? value) async {
    final appSettings = ref.read(appSettingsProvider.notifier);
    appSettings.setBrightness(value);
  }

  Future<void> setColor(Color? value) async {
    final appSettings = ref.read(appSettingsProvider.notifier);
    appSettings.setColor(value);
  }
}
