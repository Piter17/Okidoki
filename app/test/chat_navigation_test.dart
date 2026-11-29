import 'dart:async';
import 'dart:collection';

import 'package:api_bindings/api_bindings.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart' as material;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:okidoki/domain/chat/chat_message.dart';
import 'package:okidoki/domain/user/user.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snowflake_id/id.dart';

class FakeChat extends Chat {
  static final loads = <SnowflakeId, int>{};
  static final builds = <SnowflakeId, int>{};

  @override
  ChatMessagesState build(SnowflakeId chatId) {
    builds[chatId] = (builds[chatId] ?? 0) + 1;
    final messages = SplayTreeMap<SnowflakeId, ChatMessage>(
      (a, b) => b.compareTo(a),
    );
    for (var i = 1; i <= 100; i++) {
      var id = SnowflakeId(i);
      messages[id] = ChatMessage(
        id: id,
        chatId: chatId,
        senderId: SnowflakeId(0),
        content: 'Message $i',
        sent: DateTime(2026, 1, 1, 12, i),
      );
    }
    return ChatMessagesState.create().copyWith(messages: messages);
  }

  @override
  void sendTyping() {}

  @override
  Future<void> loadMore() async {
    loads[chatId] = (loads[chatId] ?? 0) + 1;
  }
}

class FakeCurrentUser extends CurrentUser {
  @override
  User build() =>
      User(id: SnowflakeId(0), email: null, boolisEmailConfirmed: false);
}

class FakeHttpClient extends HttpClient {
  static late Completer<void> response;
  static int requests = 0;

  @override
  ApiBindings build({bool authenticated = true}) {
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          requests++;
          await response.future;
          handler.resolve(
            Response<Object>(
              requestOptions: options,
              statusCode: 200,
              data: {
                'id': '101',
                'guildChannelId': '1',
                'senderId': '0',
                'content': 'sent message',
                'sendTime': DateTime(2026).toIso8601String(),
              },
            ),
          );
        },
      ),
    );
    return ApiBindings(dio: dio);
  }
}

class NavigationHarness extends ConsumerStatefulWidget {
  const NavigationHarness({super.key});

  @override
  ConsumerState<NavigationHarness> createState() => NavigationHarnessState();
}

class NavigationHarnessState extends ConsumerState<NavigationHarness> {
  late final navigation = ChatNavigationState(ref);
  final editing = ValueNotifier<ChatMessage?>(null);
  SnowflakeId channel = SnowflakeId(1);

  void select(SnowflakeId id) {
    editing.value = null;
    setState(() => channel = id);
  }

  @override
  void dispose() {
    navigation.dispose();
    editing.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    navigation.retainChat(channel);
    return material.Scaffold(
      body: Column(
        children: [
          Row(
            children: [
              for (final id in [1, 2, 3].map(SnowflakeId.new))
                material.TextButton(
                  onPressed: () => select(id),
                  child: Text('Channel $id'),
                ),
            ],
          ),
          Expanded(
            child: ChatMessageList(
              key: ValueKey(channel),
              channelId: channel,
              guild: null,
              editingMessage: editing,
              scrollPositions: navigation.scrollPositions,
              bottom: MessageTextField(
                channelId: channel,
                hintText: 'Message',
                editingMessage: editing,
                navigation: navigation,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RouteNavigationHarness extends ConsumerStatefulWidget {
  const RouteNavigationHarness({super.key});

  @override
  ConsumerState<RouteNavigationHarness> createState() =>
      _RouteNavigationHarnessState();
}

class _RouteNavigationHarnessState
    extends ConsumerState<RouteNavigationHarness> {
  late final navigation = ChatNavigationState(ref);

  @override
  void dispose() {
    navigation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => material.Navigator(
    onGenerateRoute: (_) => material.MaterialPageRoute<void>(
      maintainState: false,
      builder: (_) =>
          RouteChat(channel: SnowflakeId(1), navigation: navigation),
    ),
  );
}

class RouteChat extends StatefulWidget {
  const RouteChat({super.key, required this.channel, required this.navigation});

  final SnowflakeId channel;
  final ChatNavigationState navigation;

  @override
  State<RouteChat> createState() => _RouteChatState();
}

class _RouteChatState extends State<RouteChat> {
  final editing = ValueNotifier<ChatMessage?>(null);

  @override
  void initState() {
    super.initState();
    widget.navigation.retainChat(widget.channel);
  }

  @override
  void dispose() {
    editing.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => material.Scaffold(
    body: Column(
      children: [
        material.TextButton(
          onPressed: () {
            if (widget.channel == SnowflakeId(1)) {
              material.Navigator.of(context).push(
                material.MaterialPageRoute<void>(
                  maintainState: false,
                  builder: (_) => RouteChat(
                    channel: SnowflakeId(2),
                    navigation: widget.navigation,
                  ),
                ),
              );
            } else {
              material.Navigator.of(context).pop();
            }
          },
          child: Text(widget.channel == SnowflakeId(1) ? 'Next' : 'Back'),
        ),
        Expanded(
          child: ChatMessageList(
            channelId: widget.channel,
            guild: null,
            editingMessage: editing,
            scrollPositions: widget.navigation.scrollPositions,
            bottom: MessageTextField(
              channelId: widget.channel,
              hintText: 'Message',
              editingMessage: editing,
              navigation: widget.navigation,
            ),
          ),
        ),
      ],
    ),
  );
}

void main() {
  setUp(() {
    FakeChat.loads.clear();
    FakeChat.builds.clear();
    FakeHttpClient.requests = 0;
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpHarness(
    WidgetTester tester, {
    Widget child = const NavigationHarness(),
  }) async {
    FakeHttpClient.response = Completer<void>();
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          globalPreferencesProvider.overrideWithValue(prefs),
          chatProvider.overrideWith2((_) => FakeChat()),
          currentUserProvider.overrideWith(FakeCurrentUser.new),
          httpClientProvider.overrideWith2((_) => FakeHttpClient()),
        ],
        child: material.MaterialApp(
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en'), Locale('pl')],
          home: ThemeManager(child: child),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('drafts stay separate across channels and message editing', (
    tester,
  ) async {
    await pumpHarness(tester);
    final harness = tester.state<NavigationHarnessState>(
      find.byType(NavigationHarness),
    );
    final field = find.byType(material.TextField);

    await tester.enterText(field, 'draft one');
    harness.editing.value = ChatMessage(
      id: SnowflakeId(5),
      chatId: SnowflakeId(1),
      senderId: SnowflakeId(1),
      content: 'original message',
      sent: DateTime(2026),
    );
    await tester.pump();
    expect(
      tester.widget<material.TextField>(field).controller!.text,
      'original message',
    );
    await tester.enterText(field, 'unfinished edit');
    await tester.tap(find.text('Channel 2'));
    await tester.pumpAndSettle();
    expect(tester.widget<material.TextField>(field).controller!.text, '');
    await tester.enterText(field, 'draft two');
    await tester.tap(find.text('Channel 3'));
    await tester.pumpAndSettle();
    await tester.enterText(field, 'other guild');
    await tester.tap(find.text('Channel 1'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<material.TextField>(field).controller!.text,
      'draft one',
    );
    await tester.tap(find.text('Channel 2'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<material.TextField>(field).controller!.text,
      'draft two',
    );

    harness.navigation.clearDraftIfUnchanged(SnowflakeId(1), 'draft one');
    await tester.tap(find.text('Channel 1'));
    await tester.pumpAndSettle();
    expect(tester.widget<material.TextField>(field).controller!.text, '');
  });

  testWidgets('scroll offsets and loaded messages survive channel switches', (
    tester,
  ) async {
    await pumpHarness(tester);
    final list = find.byType(CustomScrollView);
    ScrollPosition position() => tester
        .state<ScrollableState>(
          find
              .descendant(
                of: list,
                matching: find.byType(Scrollable),
              )
              .first,
        )
        .position;

    position().jumpTo(500);
    await tester.pumpAndSettle();
    expect(FakeChat.loads[1] ?? 0, 0);
    await tester.tap(find.text('Channel 2'));
    await tester.pumpAndSettle();
    expect(position().pixels, 0);
    position().jumpTo(800);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Channel 3'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Channel 1'));
    await tester.pumpAndSettle();
    expect(position().pixels, 500);
    expect(FakeChat.builds[1], 1);
    await tester.tap(find.text('Channel 2'));
    await tester.pumpAndSettle();
    expect(position().pixels, 800);
    position().jumpTo(position().maxScrollExtent);
    await tester.pumpAndSettle();
    expect(FakeChat.loads[2], greaterThan(0));
  });

  testWidgets('draft and scroll survive a disposed route and back navigation', (
    tester,
  ) async {
    await pumpHarness(tester, child: const RouteNavigationHarness());
    final list = find.byType(CustomScrollView);
    ScrollPosition position() => tester
        .state<ScrollableState>(
          find.descendant(of: list, matching: find.byType(Scrollable)).first,
        )
        .position;
    await tester.enterText(find.byType(material.TextField), 'route draft');
    position().jumpTo(500);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(material.TextField), 'other draft');
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<material.TextField>(find.byType(material.TextField))
          .controller!
          .text,
      'route draft',
    );
    expect(position().pixels, 500);
    expect(FakeChat.builds[1], 1);
  });

  testWidgets('a send completing after navigation clears only its draft', (
    tester,
  ) async {
    await pumpHarness(tester);
    final harness = tester.state<NavigationHarnessState>(
      find.byType(NavigationHarness),
    );
    final field = find.byType(material.TextField);
    await tester.enterText(field, 'sent message');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 50));
    expect(FakeHttpClient.requests, 1);
    await tester.tap(find.text('Channel 2'));
    await tester.pumpAndSettle();
    await tester.enterText(field, 'different draft');
    await tester.tap(find.text('Channel 1'));
    await tester.pump();
    expect(find.byType(material.CircularProgressIndicator), findsOneWidget);
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pump();
    expect(FakeHttpClient.requests, 1);
    await tester.tap(find.text('Channel 2'));
    await tester.pump();
    FakeHttpClient.response.complete();
    for (
      var i = 0;
      i < 20 && harness.navigation.draft(SnowflakeId(1)).value.isNotEmpty;
      i++
    ) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(harness.navigation.draft(SnowflakeId(1)).value, '');
    expect(harness.navigation.draft(SnowflakeId(2)).value, 'different draft');
    expect(
      harness.navigation.ref
          .read(chatProvider(SnowflakeId(1)))
          .messages[101]
          ?.content,
      'sent message',
    );
    await tester.tap(find.text('Channel 1'));
    await tester.pumpAndSettle();
    expect(tester.widget<material.TextField>(field).controller!.text, '');
  });

  testWidgets('a completed send does not erase a newer draft', (tester) async {
    await pumpHarness(tester);
    final harness = tester.state<NavigationHarnessState>(
      find.byType(NavigationHarness),
    );
    final field = find.byType(material.TextField);
    await tester.enterText(field, 'sent message');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    await tester.enterText(field, 'new draft');
    FakeHttpClient.response.complete();
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 50));
      if (harness.navigation.ref
          .read(chatProvider(SnowflakeId(1)))
          .messages
          .containsKey(
            101,
          )) {
        break;
      }
    }
    expect(
      harness.navigation.ref
          .read(chatProvider(SnowflakeId(1)))
          .messages[101]
          ?.content,
      'sent message',
    );
    expect(
      tester.widget<material.TextField>(field).controller!.text,
      'new draft',
    );
  });
}
