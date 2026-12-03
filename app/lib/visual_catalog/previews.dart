import 'package:flutter/widget_previews.dart';
import 'package:flutter/widgets.dart';
import 'package:okidoki/visual_catalog/visual_catalog.dart';

final class OkidokiVisualPreview extends Preview {
  const OkidokiVisualPreview({
    required this.scenarioId,
  });

  final String scenarioId;

  @override
  Preview transform() {
    final scenario = visualScenario(scenarioId);
    return (super.transform().toBuilder()
          ..name = scenario.name
          ..group = scenario.group
          ..size = Size(
            scenario.size.width * 2 + 16,
            scenario.size.height + 32,
          ))
        .build();
  }
}

VisualScenario visualScenario(String id) =>
    visualScenarios.firstWhere((scenario) => scenario.id == id);

@Preview(
  name: 'Theme configuration',
  group: 'Catalog',
  size: Size(1200, 520),
)
Widget themeConfigurationPreview() => const VisualThemeConfigurationPreview();

@OkidokiVisualPreview(scenarioId: 'buttons')
Widget buttonsPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('buttons'),
);

@OkidokiVisualPreview(scenarioId: 'entries')
Widget entriesPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('entries'),
);

@OkidokiVisualPreview(scenarioId: 'surfaces')
Widget surfacesPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('surfaces'),
);

@OkidokiVisualPreview(scenarioId: 'user-and-navigation')
Widget userAndNavigationPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('user-and-navigation'),
);

@OkidokiVisualPreview(scenarioId: 'chat-message')
Widget chatMessagePreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('chat-message'),
);

@OkidokiVisualPreview(scenarioId: 'attachments')
Widget attachmentsPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('attachments'),
);

@OkidokiVisualPreview(scenarioId: 'welcome')
Widget welcomePreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('welcome'),
);

@OkidokiVisualPreview(scenarioId: 'login')
Widget loginPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('login'),
);

@OkidokiVisualPreview(scenarioId: 'register')
Widget registerPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('register'),
);

@OkidokiVisualPreview(scenarioId: 'register-mobile')
Widget registerMobilePreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('register-mobile'),
);

@OkidokiVisualPreview(scenarioId: 'theme-settings')
Widget themeSettingsPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('theme-settings'),
);

@OkidokiVisualPreview(scenarioId: 'language-settings')
Widget languageSettingsPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('language-settings'),
);

@OkidokiVisualPreview(scenarioId: 'add-channel')
Widget addChannelPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('add-channel'),
);

@OkidokiVisualPreview(scenarioId: 'guild-invite')
Widget guildInvitePreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('guild-invite'),
);

@OkidokiVisualPreview(scenarioId: 'guild-invite-mobile')
Widget guildInviteMobilePreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('guild-invite-mobile'),
);

@OkidokiVisualPreview(scenarioId: 'loading')
Widget loadingPreview() => VisualScenarioComparisonWidget(
  scenario: visualScenario('loading'),
);
