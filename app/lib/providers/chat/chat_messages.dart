import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart' show debugPrint, Key;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/providers/providers.dart';
import 'package:okidoki/utils/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_messages.freezed.dart';
part 'chat_messages.g.dart';

SplayTreeMap<SnowflakeId, ChatMessage> _copyMessages(
  Map<SnowflakeId, ChatMessage> messages,
) {
  final copy = SplayTreeMap<SnowflakeId, ChatMessage>(
    (key1, key2) => key2.compareTo(key1),
  );
  copy.addAll(messages);
  return copy;
}

@freezed
class const ChatMessagesState({
  required final bool isLoadingMore,
  required final bool hasMore,
  required final Map<SnowflakeId, DateTime> usersTyping,
  required final SplayTreeMap<SnowflakeId, ChatMessage> messages,
  final Object? error,
}) with _$ChatMessagesState {
  factory create() => ChatMessagesState(
    isLoadingMore: false,
    hasMore: true,
    usersTyping: {},
    messages: SplayTreeMap(
      (key1, key2) => key2.compareTo(key1),
    ),
  );

  ChatMessage? operator [](int index) =>
      messages[messages.keys.elementAtOrNull(index)];
}

@riverpod
class Chat extends _$Chat {
  @override
  ChatMessagesState build(SnowflakeId chatId) {
    ref.onDispose(() => _typingTimer?.cancel());
    ref.listen(signalrGatewayProvider, (_, next) {
      final event = next.asData?.value;
      switch (event) {
        case MessageReceived(:final message):
        case MessageEdited(:final message):
          final chatMessage = ChatMessage.fromDto(message);
          if (chatMessage.chatId == chatId) {
            updatedMessage(chatMessage);
          }
        case MessageDeleted(:final id):
          remove(id);
        default:
          break;
      }
    });
    Future.microtask(loadMore);
    return ChatMessagesState.create();
  }

  DateTime? _lastTypingSent;
  Timer? _typingTimer;

  void sendTyping() {
    if (_lastTypingSent == null ||
        _lastTypingSent!.timeSinceNow > Duration(seconds: 3)) {
      _lastTypingSent = DateTime.now();
      ref.read(signalRClientProvider.notifier).typing(chatId);
    }
  }

  void receiveTyping(SnowflakeId userId, DateTime dateTime) {
    state = state.copyWith(
      usersTyping: {...state.usersTyping, userId: dateTime},
    );

    _typingTimer?.cancel();
    _typingTimer = Timer.periodic(
      Duration(seconds: 1),
      (timer) {
        final usersTyping = Map<SnowflakeId, DateTime>.of(state.usersTyping)
          ..removeWhere(
            (user, time) => time.timeSinceNow > Duration(seconds: 5),
          );
        state = state.copyWith(usersTyping: usersTyping);
        if (usersTyping.isEmpty) {
          timer.cancel();
        }
      },
    );
  }

  Future<List<ChatMessage>> _loadOlderMessages({
    required SnowflakeId? beforeId,
  }) async {
    final messages = await ref.callApi(
      (api, ct) => api.getChannelApi().getMessages(
        channelId: chatId,
        cursor: beforeId,
        direction: .prev,
      ),
    );
    return messages.map(ChatMessage.fromDto).toList();
  }

  Future<void> loadMore() async {
    final current = state;

    debugPrint('loadMore Current state: $current');

    if (current.isLoadingMore || !current.hasMore) {
      return;
    }

    final oldestId = current.messages.isEmpty
        ? null
        : current.messages.lastKey();
    state = current.copyWith(isLoadingMore: true, error: null);

    debugPrint('loadMore2 Current state: $state');

    try {
      debugPrint('oldestId: $oldestId');
      final messages = await _loadOlderMessages(
        beforeId: oldestId,
      );

      debugPrint('messages loaded: ${messages.length}');
      final latest = state;
      final mergedMessages = _copyMessages(latest.messages)
        ..addEntries(
          messages.map((message) => MapEntry(message.id, message)),
        );
      state = latest.copyWith(
        messages: mergedMessages,
        hasMore: messages.isNotEmpty,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(error: e);
    } finally {
      state = state.copyWith(isLoadingMore: false);
    }
  }

  void remove(SnowflakeId id) {
    if (!state.messages.containsKey(id)) return;
    final messages = _copyMessages(state.messages)..remove(id);
    state = state.copyWith(messages: messages);
  }

  void updatedMessage(ChatMessage message) {
    if (message.chatId != chatId) return;
    final messages = _copyMessages(state.messages)..[message.id] = message;
    state = state.copyWith(messages: messages);
  }
}

@riverpod
class Message extends _$Message {
  @override
  ChatMessage build(SnowflakeId chatId, SnowflakeId messageId) {
    final messages = ref.watch(chatProvider(chatId));
    return messages.messages[messageId]!;
  }
}

@riverpod
class SkeletonMessage extends _$SkeletonMessage {
  static final _items = List.generate(
    10,
    (index) => ChatMessage(
      id: SnowflakeId(index),
      chatId: SnowflakeId(0),
      senderId: SnowflakeId(0),
      content: TextGen.sentence(3, 10),
      sent: DateTime.now(),
      modified: null,
    ),
  );

  @override
  ChatMessage build(Key key) {
    final item = key.hashCode % 10;
    return _items[item];
  }
}
