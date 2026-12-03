import 'package:api_bindings/api_bindings.dart';
import 'package:flutter/widgets.dart';
import 'package:hooks_riverpod/experimental/mutation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/mutations/mutations/chat/chat_mutations.dart';
import 'package:okidoki/providers/chat/chat_messages.dart';

class ChatNavigationState {
  ChatNavigationState(this.ref);

  final WidgetRef ref;
  final scrollPositions = PageStorageBucket();
  final _drafts = <SnowflakeId, ValueNotifier<String>>{};
  final _chats = <SnowflakeId, ProviderSubscription<ChatMessagesState>>{};
  final _sends = <SnowflakeId, Mutation<ChatMessageDto>>{};
  final _edits = <SnowflakeId, Mutation<ChatMessageDto>>{};
  bool _disposed = false;

  ValueNotifier<String> draft(SnowflakeId channelId) =>
      _drafts.putIfAbsent(channelId, () => ValueNotifier(''));

  Mutation<ChatMessageDto> sendMutation(SnowflakeId channelId) =>
      _sends.putIfAbsent(channelId, ChatMutations.getSendMessage);

  Mutation<ChatMessageDto> editMutation(SnowflakeId channelId) =>
      _edits.putIfAbsent(channelId, ChatMutations.getEditMessage);

  void retainChat(SnowflakeId channelId) {
    _chats.putIfAbsent(
      channelId,
      () => ref.listenManual(chatProvider(channelId), (_, _) {}),
    );
  }

  void clearDraftIfUnchanged(SnowflakeId channelId, String text) {
    if (_disposed) return;
    final current = draft(channelId);
    if (current.value == text) current.value = '';
  }

  void updateMessage(ChatMessage message) {
    if (_disposed) return;
    ref.read(chatProvider(message.chatId).notifier).updatedMessage(message);
  }

  void dispose() {
    _disposed = true;
    for (final subscription in _chats.values) {
      subscription.close();
    }
    for (final draft in _drafts.values) {
      draft.dispose();
    }
  }
}

class ChatNavigationScope extends InheritedWidget {
  const ChatNavigationScope({
    super.key,
    required this.state,
    required super.child,
  });

  final ChatNavigationState state;

  static ChatNavigationState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ChatNavigationScope>()!.state;

  @override
  bool updateShouldNotify(ChatNavigationScope oldWidget) =>
      state != oldWidget.state;
}
