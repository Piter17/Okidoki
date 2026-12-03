import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';

class ThemeSettingsPage extends HookConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(currentThemeProvider);

    return BaseSettingsPage.column(
      [
        TitleEntry(Text(context.s.settings_theme_title)),
        DropdownEntry<Brightness?>(
          text: Text(context.s.settings_theme_mode),
          value: theme.brightness,
          possibleValues: {
            null: context.s.settings_theme_system,
            Brightness.light: context.s.settings_theme_light,
            Brightness.dark: context.s.settings_theme_dark,
          },
          onItemSelected: ref.read(currentThemeProvider.notifier).setBrightness,
        ),
        DropdownEntry<Color?>(
          text: Text(context.s.settings_primary_color),
          value: theme.primaryColor,
          possibleValues: {
            for (final color in ThemeSettings.primaryColors)
              color: switch (color) {
                ThemeSettings.redPrimaryColor => context.s.settings_color_red,
                ThemeSettings.greenPrimaryColor =>
                  context.s.settings_color_green,
                _ => context.flexTranslations.Default(.male),
              },
          },
          onItemSelected: ref.read(currentThemeProvider.notifier).setColor,
        ),
      ],
    );
  }
}
