import 'package:auto_route/auto_route.dart';
import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';
import 'package:okidoki/utils/utils.dart';

@RoutePage()
class const GuildChatPage({
  super.key,
  @PathParam() required final String? channelId,
  @PathParam() required final String? guildId,
}) extends StatefulHookConsumerWidget {
  @override
  ConsumerState<GuildChatPage> createState() => _GuildChatPageState(
    channelId: channelId.toNullableSnowflake(),
    guildId: guildId.toNullableSnowflake(),
  );
}

class _GuildChatPageState({
  final SnowflakeId? channelId,
  final SnowflakeId? guildId,
}) extends ConsumerState<GuildChatPage> {
  final _editingMessage = ValueNotifier<ChatMessage?>(null);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (channelId != null) {
      ChatNavigationScope.of(context).retainChat(channelId!);
    }
  }

  @override
  void didUpdateWidget(covariant GuildChatPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.channelId != widget.channelId ||
        oldWidget.guildId != widget.guildId) {
      _editingMessage.value = null;
      final channelId = this.channelId;
      if (channelId != null) {
        ChatNavigationScope.of(context).retainChat(channelId);
      }
    }
  }

  @override
  void dispose() {
    _editingMessage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(appSettingsProvider);
    if (channelId == null) {
      return const Center(
        child: Text("nic tu nie ma :o"),
      );
    }

    final guild = ref.watch(guildProvider(guildId!));
    final channel = guild.value?.mapOrNull(
      asMember: (value) =>
          value.channels?.where((x) => x.id == channelId).firstOrNull,
    );

    final users = ref.watch(guildUsersProvider(guildId!));
    final messagesKey = ValueKey(channelId);
    final navigation = ChatNavigationScope.of(context);

    return BaseMainScreen(
      topBar: ChatTopBar(
        channel,
        isUserListVisible: settings.isUserListVisible,
        setUserListVisible: ref
            .read(appSettingsProvider.notifier)
            .setUserListVisible,
      ),
      body: ChatMessageList(
        key: messagesKey,
        guild: guild.value,
        channelId: channelId!,
        editingMessage: _editingMessage,
        scrollPositions: navigation.scrollPositions,
        bottom: MessageTextField(
          channelId: channelId!,
          guildId: guildId,
          editingMessage: _editingMessage,
          navigation: navigation,
          hintText: channel != null
              ? context.s.chat_message_hint(channel.name)
              : context.s.chat_message_hint(TextGen.channelName()),
        ),
      ),
      right: settings.isUserListVisible
          ? ListView.builder(
              itemCount: users.value?.length ?? 0,
              itemBuilder: (context, index) {
                final user = users.value?[index];

                return user == null
                    ? UserTile.skeleton(key: ValueKey(index))
                    : UserTile(
                        key: ValueKey(user.id),
                        user: user,
                      );
              },
            )
          : null,
    );
  }
}

class ChatTopBar extends BaseTopBar {
  final GuildChannel? channel;
  final bool isUserListVisible;
  final void Function(bool) setUserListVisible;

  const ChatTopBar(
    this.channel, {
    super.key,
    required this.isUserListVisible,
    required this.setUserListVisible,
  });

  @override
  bool get isLoading => channel == null;

  @override
  Widget? get prefixIcon => Icon(Icons.tag);

  @override
  List<Widget>? get actions => [
    Icon(Icons.phone),
    IconButton(
      onPressed: () => setUserListVisible(!isUserListVisible),
      icon: Icon(Icons.pin),
    ),
  ];

  @override
  Widget? get title => channel == null
      ? Text(TextGen.channelName())
      : ChatContextMenu(
          chatId: channel!.id,
          child: Text(channel!.name),
        );
}
