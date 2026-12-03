import 'dart:async';
import 'dart:collection';

import 'package:api_bindings/api_bindings.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:okidoki/core/core.dart' hide Settings;
import 'package:okidoki/core/types/user_settings.dart';
import 'package:okidoki/domain/domain.dart' as domain;
import 'package:okidoki/forms/auth_forms.dart' as auth_forms;
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart' as providers;
import 'package:okidoki/providers/providers.dart';
import 'package:snowflake_id/snowflake_id.dart';

typedef VisualScenarioBuilder = Widget Function();

final class VisualScenario {
  const VisualScenario({
    required this.id,
    required this.name,
    required this.group,
    required this.size,
    required this.builder,
  });

  final String id;
  final String name;
  final String group;
  final Size size;
  final VisualScenarioBuilder builder;
}

class VisualScenarioWidget extends StatelessWidget {
  const VisualScenarioWidget({
    super.key,
    required this.scenario,
    this.brightness,
    this.themeSettings,
    this.themeSlot,
  });

  final VisualScenario scenario;
  final Brightness? brightness;
  final ThemeSettings? themeSettings;
  final VisualThemeSlot? themeSlot;

  @override
  Widget build(BuildContext context) {
    final effectiveBrightness =
        brightness ?? MediaQuery.platformBrightnessOf(context);
    final settings =
        themeSettings ??
        ThemeSettings.fromBrightness(
          brightness: effectiveBrightness,
          isBrightnessSetByUser: brightness != null,
        );

    return ProviderScope(
      overrides: [
        appSettingsProvider.overrideWith(
          () => _VisualAppSettings(settings),
        ),
        currentThemeProvider.overrideWith(
          () => _VisualTheme(settings, themeSlot),
        ),
        chatProvider.overrideWith2((_) => _VisualChat()),
        userProfileProvider.overrideWith2((_) => _VisualUserProfile()),
        currentUserProvider.overrideWith(_VisualCurrentUser.new),
        loginFormProvider.overrideWith(_VisualLoginFormProvider.new),
        registerFormProvider(
          guildInvitationCode: null,
        ).overrideWith(
          _VisualRegisterFormProvider.new,
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('en'),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: Language.supportedLocales,
        home: ThemeManager(
          child: Scaffold(
            body: SizedBox.fromSize(
              size: scenario.size,
              child: scenario.builder(),
            ),
          ),
        ),
      ),
    );
  }
}

enum VisualThemeSlot { theme1, theme2 }

final class VisualThemeConfiguration {
  const VisualThemeConfiguration({
    required this.settings,
    this.hasCustomBackground = false,
  });

  final ThemeSettings settings;
  final bool hasCustomBackground;
}

final class VisualThemeCatalogController extends ChangeNotifier {
  VisualThemeCatalogController()
    : _theme1 = ValueNotifier(
        VisualThemeConfiguration(
          settings: ThemeSettings.fromBrightness(
            brightness: Brightness.light,
            isBrightnessSetByUser: true,
          ),
        ),
      ),
      _theme2 = ValueNotifier(
        VisualThemeConfiguration(
          settings: ThemeSettings.fromBrightness(
            brightness: Brightness.dark,
            isBrightnessSetByUser: true,
          ),
        ),
      );

  final ValueNotifier<VisualThemeConfiguration> _theme1;
  final ValueNotifier<VisualThemeConfiguration> _theme2;

  VisualThemeConfiguration get theme1 => _theme1.value;
  VisualThemeConfiguration get theme2 => _theme2.value;

  VisualThemeConfiguration configuration(VisualThemeSlot slot) =>
      listenable(slot).value;

  ValueNotifier<VisualThemeConfiguration> listenable(VisualThemeSlot slot) =>
      switch (slot) {
        VisualThemeSlot.theme1 => _theme1,
        VisualThemeSlot.theme2 => _theme2,
      };

  void setBrightness(
    VisualThemeSlot slot,
    Brightness? brightness,
    Brightness systemBrightness,
  ) {
    final current = configuration(slot);
    final effectiveBrightness = brightness ?? systemBrightness;
    _replace(
      slot,
      VisualThemeConfiguration(
        settings: ThemeSettings.fromBrightness(
          brightness: effectiveBrightness,
          isBrightnessSetByUser: brightness != null,
          primaryColor: current.settings.primaryColor,
          isColorSetByUser: current.settings.isColorSetByUser,
          backgroundColor: current.hasCustomBackground
              ? current.settings.backgroundColor
              : null,
          transparency: current.settings.transparency,
        ),
        hasCustomBackground: current.hasCustomBackground,
      ),
    );
  }

  void setPrimaryColor(VisualThemeSlot slot, Color? color) {
    final current = configuration(slot);
    _replace(
      slot,
      VisualThemeConfiguration(
        settings: ThemeSettings.fromBrightness(
          brightness: current.settings.brightness,
          isBrightnessSetByUser: current.settings.isBrightnessSetByUser,
          primaryColor: color ?? ThemeSettings.defaultPrimaryColor,
          isColorSetByUser: color != null,
          backgroundColor: current.hasCustomBackground
              ? current.settings.backgroundColor
              : null,
          transparency: current.settings.transparency,
        ),
        hasCustomBackground: current.hasCustomBackground,
      ),
    );
  }

  void setBackgroundColor(VisualThemeSlot slot, Color color) {
    final current = configuration(slot);
    _replace(
      slot,
      VisualThemeConfiguration(
        settings: ThemeSettings.fromBrightness(
          brightness: current.settings.brightness,
          isBrightnessSetByUser: current.settings.isBrightnessSetByUser,
          primaryColor: current.settings.primaryColor,
          isColorSetByUser: current.settings.isColorSetByUser,
          backgroundColor: color,
          transparency: current.settings.transparency,
        ),
        hasCustomBackground: true,
      ),
    );
  }

  void resetBackgroundColor(VisualThemeSlot slot) {
    final current = configuration(slot);
    _replace(
      slot,
      VisualThemeConfiguration(
        settings: ThemeSettings.fromBrightness(
          brightness: current.settings.brightness,
          isBrightnessSetByUser: current.settings.isBrightnessSetByUser,
          primaryColor: current.settings.primaryColor,
          isColorSetByUser: current.settings.isColorSetByUser,
          transparency: current.settings.transparency,
        ),
      ),
    );
  }

  void _replace(
    VisualThemeSlot slot,
    VisualThemeConfiguration configuration,
  ) {
    listenable(slot).value = configuration;
    notifyListeners();
  }
}

final visualThemeCatalogController = VisualThemeCatalogController();

class VisualScenarioComparisonWidget extends StatelessWidget {
  const VisualScenarioComparisonWidget({super.key, required this.scenario});

  final VisualScenario scenario;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (final slot in VisualThemeSlot.values) ...[
        Expanded(
          child: Column(
            children: [
              SizedBox(
                height: 32,
                child: Center(child: Text(_slotName(slot))),
              ),
              Expanded(
                child: VisualScenarioWidget(
                  scenario: scenario,
                  themeSettings: visualThemeCatalogController
                      .configuration(slot)
                      .settings,
                  themeSlot: slot,
                ),
              ),
            ],
          ),
        ),
        if (slot == VisualThemeSlot.theme1) const SizedBox(width: 16),
      ],
    ],
  );
}

String _slotName(VisualThemeSlot slot) => switch (slot) {
  VisualThemeSlot.theme1 => 'Theme 1',
  VisualThemeSlot.theme2 => 'Theme 2',
};

class VisualThemeConfigurationPreview extends StatelessWidget {
  const VisualThemeConfigurationPreview({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: AnimatedBuilder(
        animation: visualThemeCatalogController,
        builder: (context, child) => Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            spacing: 24,
            children: [
              for (final slot in VisualThemeSlot.values)
                Expanded(
                  child: _VisualThemeConfigurationPanel(slot: slot),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _VisualThemeConfigurationPanel extends StatelessWidget {
  const _VisualThemeConfigurationPanel({required this.slot});

  final VisualThemeSlot slot;

  @override
  Widget build(BuildContext context) {
    final configuration = visualThemeCatalogController.configuration(slot);
    final settings = configuration.settings;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _slotName(slot),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            DropdownMenu<Brightness?>(
              label: const Text('Appearance'),
              initialSelection: settings.isBrightnessSetByUser
                  ? settings.brightness
                  : null,
              expandedInsets: EdgeInsets.zero,
              onSelected: (brightness) =>
                  visualThemeCatalogController.setBrightness(
                    slot,
                    brightness,
                    MediaQuery.platformBrightnessOf(context),
                  ),
              dropdownMenuEntries: const [
                DropdownMenuEntry(value: null, label: 'System'),
                DropdownMenuEntry(value: Brightness.light, label: 'Light'),
                DropdownMenuEntry(value: Brightness.dark, label: 'Dark'),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Primary color'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final color in ThemeSettings.primaryColors)
                  ChoiceChip(
                    selected: settings.primaryColor == color,
                    label: Text(_hexColor(color)),
                    avatar: _ColorSwatch(color),
                    onSelected: (_) => visualThemeCatalogController
                        .setPrimaryColor(slot, color),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            _HexColorField(
              label: 'Custom primary color',
              color: settings.primaryColor,
              onColor: (color) =>
                  visualThemeCatalogController.setPrimaryColor(slot, color),
            ),
            const SizedBox(height: 24),
            _HexColorField(
              label: 'Custom background color',
              color: settings.backgroundColor,
              onColor: (color) =>
                  visualThemeCatalogController.setBackgroundColor(slot, color),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () =>
                  visualThemeCatalogController.resetBackgroundColor(slot),
              child: const Text('Use default background'),
            ),
          ],
        ),
      ),
    );
  }
}

class _HexColorField extends StatefulWidget {
  const _HexColorField({
    required this.label,
    required this.color,
    required this.onColor,
  });

  final String label;
  final Color color;
  final ValueChanged<Color> onColor;

  @override
  State<_HexColorField> createState() => _HexColorFieldState();
}

class _HexColorFieldState extends State<_HexColorField> {
  late final TextEditingController controller;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: _hexColor(widget.color));
  }

  @override
  void didUpdateWidget(covariant _HexColorField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.color != widget.color) {
      controller.text = _hexColor(widget.color);
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _apply() {
    final color = _parseHexColor(controller.text);
    setState(() => hasError = color == null);
    if (color != null) widget.onColor(color);
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: '#RRGGBB',
        errorText: hasError ? 'Use six hex digits, e.g. #336699' : null,
        prefixIcon: _ColorSwatch(widget.color),
        suffixIcon: IconButton(
          tooltip: 'Apply',
          onPressed: _apply,
          icon: const Icon(Icons.check),
        ),
      ),
      onChanged: (_) {
        if (hasError) setState(() => hasError = false);
      },
      onSubmitted: (_) => _apply(),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch(this.color);

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 18,
    height: 18,
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
      border: Border.all(color: Theme.of(context).dividerColor),
    ),
  );
}

String _hexColor(Color color) =>
    '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';

Color? _parseHexColor(String value) {
  final normalized = value.trim().replaceFirst('#', '');
  if (normalized.length != 6) {
    return null;
  }
  final parsed = int.tryParse(normalized, radix: 16);
  return parsed == null ? null : Color(0xff000000 | parsed);
}

const List<VisualScenario> visualScenarios = [
  VisualScenario(
    id: 'buttons',
    name: 'Buttons',
    group: 'Design system',
    size: Size(760, 420),
    builder: _buttons,
  ),
  VisualScenario(
    id: 'entries',
    name: 'Entries',
    group: 'Design system',
    size: Size(760, 560),
    builder: _entries,
  ),
  VisualScenario(
    id: 'surfaces',
    name: 'Surfaces',
    group: 'Design system',
    size: Size(900, 1200),
    builder: _surfaces,
  ),
  VisualScenario(
    id: 'user-and-navigation',
    name: 'User and navigation',
    group: 'Components',
    size: Size(620, 620),
    builder: _userAndNavigation,
  ),
  VisualScenario(
    id: 'chat-message',
    name: 'Chat message',
    group: 'Chat',
    size: Size(760, 420),
    builder: _chatMessage,
  ),
  VisualScenario(
    id: 'attachments',
    name: 'Attachments',
    group: 'Chat',
    size: Size(520, 260),
    builder: _attachments,
  ),
  VisualScenario(
    id: 'welcome',
    name: 'Welcome page',
    group: 'Pages',
    size: Size(520, 420),
    builder: _welcome,
  ),
  VisualScenario(
    id: 'login',
    name: 'Login form',
    group: 'Pages',
    size: Size(620, 620),
    builder: _login,
  ),
  VisualScenario(
    id: 'register',
    name: 'Register form',
    group: 'Pages',
    size: Size(620, 700),
    builder: _register,
  ),
  VisualScenario(
    id: 'register-mobile',
    name: 'Register form on phone',
    group: 'Pages',
    size: Size(390, 760),
    builder: _registerMobile,
  ),
  VisualScenario(
    id: 'theme-settings',
    name: 'Theme settings',
    group: 'Settings',
    size: Size(760, 520),
    builder: _themeSettings,
  ),
  VisualScenario(
    id: 'language-settings',
    name: 'Language settings',
    group: 'Settings',
    size: Size(760, 520),
    builder: _languageSettings,
  ),
  VisualScenario(
    id: 'add-channel',
    name: 'Add channel dialog',
    group: 'Dialogs',
    size: Size(620, 520),
    builder: _addChannel,
  ),
  VisualScenario(
    id: 'guild-invite',
    name: 'Guild invite dialog',
    group: 'Dialogs',
    size: Size(620, 560),
    builder: _guildInvite,
  ),
  VisualScenario(
    id: 'guild-invite-mobile',
    name: 'Guild invite dialog on phone',
    group: 'Dialogs',
    size: Size(390, 560),
    builder: _guildInviteMobile,
  ),
  VisualScenario(
    id: 'loading',
    name: 'Loading page',
    group: 'Pages',
    size: Size(520, 360),
    builder: _loading,
  ),
];

class _VisualAppSettings extends AppSettingsNotifier {
  _VisualAppSettings(this.theme);

  final ThemeSettings theme;

  @override
  Settings build() => Settings(
    brightness: theme.isBrightnessSetByUser ? theme.brightness : null,
    color: theme.isColorSetByUser ? theme.primaryColor : null,
    navigatorWidth: 234,
    language: Language.fromStorage('en'),
    developerMode: false,
    isUserListVisible: true,
  );
}

class _VisualTheme extends providers.CurrentTheme {
  _VisualTheme(this.initialSettings, this.slot);

  final ThemeSettings initialSettings;
  final VisualThemeSlot? slot;

  @override
  ThemeSettings build() {
    final currentSlot = slot;
    if (currentSlot == null) return initialSettings;

    void updateTheme() {
      state = visualThemeCatalogController.configuration(currentSlot).settings;
    }

    final themeListenable = visualThemeCatalogController.listenable(
      currentSlot,
    );
    themeListenable.addListener(updateTheme);
    ref.onDispose(() => themeListenable.removeListener(updateTheme));
    return visualThemeCatalogController.configuration(currentSlot).settings;
  }

  @override
  Future<void> setBrightness(Brightness? value) async {
    final currentSlot = slot;
    if (currentSlot == null) return;
    visualThemeCatalogController.setBrightness(
      currentSlot,
      value,
      WidgetsBinding.instance.platformDispatcher.platformBrightness,
    );
  }

  @override
  Future<void> setColor(Color? value) async {
    final currentSlot = slot;
    if (currentSlot == null) return;
    visualThemeCatalogController.setPrimaryColor(currentSlot, value);
  }
}

class _VisualChat extends providers.Chat {
  @override
  ChatMessagesState build(SnowflakeId chatId) {
    final messages = SplayTreeMap<SnowflakeId, domain.ChatMessage>(
      (left, right) => right.compareTo(left),
    );
    messages[_visualMessage.id] = _visualMessage;
    return ChatMessagesState.create().copyWith(messages: messages);
  }
}

class _VisualUserProfile extends providers.UserProfile {
  @override
  FutureOr<domain.UserProfile> build(SnowflakeId userId) => _visualUser;
}

class _VisualCurrentUser extends providers.CurrentUser {
  @override
  FutureOr<domain.User?> build() => domain.User(
    id: _visualUser.id,
    email: 'marta@example.com',
    boolisEmailConfirmed: true,
  );
}

class _VisualLoginFormProvider extends providers.LoginFormProvider {
  @override
  Future<auth_forms.LoginForm> build() async => auth_forms.LoginForm(
    passwordOptions: _visualPasswordOptions,
  );
}

class _VisualRegisterFormProvider extends providers.RegisterFormProvider {
  @override
  Future<auth_forms.RegisterForm> build({
    required String? guildInvitationCode,
  }) async => auth_forms.FullRegisterForm(
    guildInvitationCode: guildInvitationCode,
    passwordOptions: _visualPasswordOptions,
  );
}

final domain.UserProfile _visualUser = domain.UserProfile.fromDto(
  UserProfileDto(
    id: SnowflakeId(42),
    userName: 'marta.nowak',
    nickname: 'Marta',
    state: UserOnlineState.online,
  ),
);

final domain.Guild _visualGuild = domain.Guild.profile(
  id: SnowflakeId(7),
  name: 'Okidoki team',
  mainChannelId: SnowflakeId(12),
  image: null,
);

const domain.PasswordOptions _visualPasswordOptions = domain.PasswordOptions(
  requiredLength: 8,
  requiredUniqueChars: 1,
  requireNonAlphanumeric: true,
  requireLowercase: true,
  requireUppercase: true,
  requireDigit: true,
);

final domain.ChatMessage _visualMessage = domain.ChatMessage(
  id: SnowflakeId(9),
  senderId: _visualUser.id,
  chatId: SnowflakeId(12),
  content:
      '**Visual regression** is ready.\n\n'
      'This message has two lines so wrapping stays covered.',
  sent: DateTime.utc(2026, 1, 15, 12, 34),
  modified: DateTime.utc(2026, 1, 15, 12, 40),
);

Widget _buttons() => Padding(
  padding: const EdgeInsets.all(32),
  child: Wrap(
    spacing: 20,
    runSpacing: 20,
    children: [
      Button(
        onPressed: () {},
        child: const Text('Primary'),
      ),
      const Button(
        onPressed: null,
        child: Text('Disabled'),
      ),
      Button(
        buttonType: .secondary,
        onPressed: () {},
        child: const Text('Secondary'),
      ),
      Button(
        buttonType: .text,
        onPressed: () {},
        child: const Text('Text'),
      ),
      Button.icon(
        buttonType: .primary,
        onPressed: () {},
        icon: const Icon(Icons.send),
        label: const Text('With icon'),
      ),
      Button.icon(
        buttonType: .textRadio,
        onPressed: () {},
        icon: const Icon(Icons.radio_button_unchecked),
        label: const Text('Radio'),
      ),
      Button.icon(
        buttonType: .textRadioOn,
        onPressed: () {},
        icon: const Icon(Icons.radio_button_checked),
        label: const Text('Radio active'),
      ),
    ],
  ),
);

Widget _entries() => SingleChildScrollView(
  padding: const EdgeInsets.all(32),
  child: Column(
    children: [
      SwitchEntry(
        text: const Text('Notifications'),
        subText: const Text('Show a notification for every new message.'),
        value: true,
        onChanged: (_) {},
      ),
      SwitchEntry(
        text: const Text('Unavailable setting'),
        value: false,
      ),
      Entry(
        text: const Text('Account'),
        subText: const Text('Settings and security'),
        child: const Icon(Icons.chevron_right),
      ),
      TextEntry(
        text: const Text('Display name'),
        value: 'Marta',
        readOnly: true,
      ),
      DropdownEntry<String>(
        text: const Text('Status'),
        value: 'online',
        possibleValues: const {
          'online': 'Online',
          'away': 'Away',
          'offline': 'Offline',
        },
        onItemSelected: (_) {},
      ),
    ],
  ),
);

Widget _surfaces() => const TestSurfacesPage();

Widget _userAndNavigation() => Padding(
  padding: const EdgeInsets.all(32),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 12,
    children: [
      UserTile(user: _visualUser),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GuildIcon(guildProfile: _visualGuild, isSelected: true),
          const DMIcon(unreadItems: 3),
          const AddGuildIcon(),
          AvatarStatusBadge(
            state: UserOnlineState.online,
            child: UserAvatar(id: SnowflakeId(21), image: null),
          ),
        ],
      ),
      SizedBox(
        height: 56,
        child: UserBottomBar(
          user: _visualUser,
        ),
      ),
    ],
  ),
);

Widget _chatMessage() => Padding(
  padding: const EdgeInsets.all(24),
  child: Column(
    children: [
      UiMessage(
        messageId: _visualMessage.id,
        guildId: SnowflakeId(7),
        chatId: _visualMessage.chatId,
        compact: false,
      ),
      UiMessage(
        messageId: _visualMessage.id,
        guildId: SnowflakeId(7),
        chatId: _visualMessage.chatId,
        compact: true,
      ),
    ],
  ),
);

Widget _attachments() => const Center(
  child: Wrap(
    spacing: 16,
    children: [
      AttachmentTile(),
      AttachmentTile(),
      AttachmentTile(),
    ],
  ),
);

Widget _welcome() => const Center(
  child: Padding(
    padding: EdgeInsets.all(32),
    child: WelcomePage(),
  ),
);

Widget _login() => Center(
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 500),
    child: Surface(
      variant: SurfaceThemes.popup,
      borderRadius: const BorderRadius.all(Radius.circular(24)),
      padding: const EdgeInsets.all(32),
      child: const LoginPage(),
    ),
  ),
);

Widget _register() => Center(
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 500),
    child: Surface(
      variant: SurfaceThemes.popup,
      borderRadius: const BorderRadius.all(Radius.circular(24)),
      padding: const EdgeInsets.all(32),
      child: const RegisterPage(),
    ),
  ),
);

Widget _registerMobile() => Center(
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Surface(
      variant: SurfaceThemes.popup,
      borderRadius: const BorderRadius.all(Radius.circular(24)),
      padding: const EdgeInsets.all(20),
      child: const SingleChildScrollView(child: RegisterPage()),
    ),
  ),
);

Widget _themeSettings() => const Padding(
  padding: EdgeInsets.all(24),
  child: ThemeSettingsPage(),
);

Widget _languageSettings() => const Padding(
  padding: EdgeInsets.all(24),
  child: LanguageSettingsPage(),
);

Widget _addChannel() => Center(
  child: SizedBox(
    width: 560,
    child: Surface(
      variant: .popup,
      child: AddChannelDialog(guildId: SnowflakeId(7)),
    ),
  ),
);

Widget _guildInvite() => Center(
  child: SizedBox(
    width: 480,
    child: Surface(
      variant: SurfaceThemes.popup,
      child: GuildInviteView(
        guild: _visualGuild,
        invitationUrl:
            'https://okidoki.app/invite/visual-regression-invitation',
      ),
    ),
  ),
);

Widget _guildInviteMobile() => Center(
  child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Surface(
      variant: SurfaceThemes.popup,
      child: GuildInviteView(
        guild: _visualGuild,
        invitationUrl:
            'https://okidoki.app/invite/visual-regression-invitation',
      ),
    ),
  ),
);

Widget _loading() => const LoadingPage();
