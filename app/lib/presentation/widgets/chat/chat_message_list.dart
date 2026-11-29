import 'package:okidoki/domain/domain.dart' as domain;
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';
import 'package:snowflake_id/id.dart';

class ChatListNotification extends Notification {
  const ChatListNotification();
}

class ChatEditMessageNotification extends ChatListNotification {
  const ChatEditMessageNotification(this.messageId);

  final SnowflakeId messageId;
}

class ChatMessageList extends ConsumerStatefulWidget {
  final domain.Guild? guild;
  final SnowflakeId channelId;
  final ValueNotifier<domain.ChatMessage?> editingMessage;
  final PageStorageBucket scrollPositions;
  final Widget? bottom;

  const ChatMessageList({
    super.key,
    required this.channelId,
    required this.guild,
    required this.editingMessage,
    required this.scrollPositions,
    this.bottom,
  });

  @override
  ConsumerState<ChatMessageList> createState() => _ChatMessageListState();
}

class _ChatMessageListState extends ConsumerState<ChatMessageList> {
  final ScrollController _scrollController = ScrollController();

  static const double _edgeThreshold = 300;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    // _signalrSubscription = ref.listenManual<AsyncValue<RealTimeEvent>>(
    //   signalrGatewayProvider,
    //   (_, next) {
    //     next.when(
    //       data: (event) {
    //         if (!mounted) return;

    //         setState(() {
    //           switch (event) {
    //             case Typing(
    //               :final channelId,
    //               :final userId,
    //               :final dateTime,
    //             ):
    //               print(
    //                 "Typing event: channelId=$channelId, userId=$userId, dateTime=$dateTime",
    //               );
    //           }
    //         });
    //       },
    //       error: (_, _) {},
    //       loading: () {},
    //     );
    //   },
    // );
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;
    final pixels = position.pixels;
    final maxScroll = position.maxScrollExtent;

    if (maxScroll - pixels <= _edgeThreshold) {
      ref.read(chatProvider(widget.channelId).notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final chat = ref.watch(chatProvider(widget.channelId));

    return ValueListenableBuilder<domain.ChatMessage?>(
      valueListenable: widget.editingMessage,
      builder: (context, editingMessage, _) =>
          NotificationListener<ChatListNotification>(
            onNotification: (notification) {
              if (notification is ChatEditMessageNotification) {
                final message = ref
                    .read(chatProvider(widget.channelId))
                    .messages[notification.messageId];
                if (message != null) {
                  widget.editingMessage.value = message;
                }
                return true;
              }
              return false;
            },
            child: Column(
              children: [
                Expanded(
                  child: PageStorage(
                    bucket: widget.scrollPositions,
                    child: CustomScrollView(
                      key: PageStorageKey(widget.channelId),
                      reverse: true,
                      controller: _scrollController,
                      slivers: [
                        if (chat.error != null)
                          SliverToBoxAdapter(
                            child: Center(
                              child: Button(
                                buttonType: .text,
                                onPressed: () => ref
                                    .read(
                                      chatProvider(widget.channelId).notifier,
                                    )
                                    .loadMore(),
                                child: Text(context.s.generic_retry),
                              ),
                            ),
                          ),
                        SliverList.builder(
                          itemCount: chat.messages.length,
                          itemBuilder: (context, index) {
                            final msg = chat[index]!;
                            final prev = chat[index + 1];

                            final compact =
                                prev != null &&
                                msg.senderId == prev.senderId &&
                                msg.sent.difference(prev.sent) <
                                    const Duration(minutes: 5);

                            return UiMessage(
                              key: ValueKey(msg.id),
                              compact: compact,
                              editMode: editingMessage?.id == msg.id,
                              chatId: widget.channelId,
                              guildId: widget.guild?.id,
                              messageId: msg.id,
                            );
                          },
                        ),
                        if (chat.isLoadingMore)
                          SliverList.builder(
                            itemCount: 10,
                            itemBuilder: (_, index) =>
                                UiMessage.skeleton(key: ValueKey(index)),
                          ),
                      ],
                    ),
                  ),
                ),
                if (widget.bottom != null)
                  Padding(
                    padding: context.values.chatMessageEntryPadding,
                    child: widget.bottom,
                  ),
              ],
            ),
          ),
    );
  }
}
