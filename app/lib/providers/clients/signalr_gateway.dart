import 'dart:async';

import 'package:api_bindings/api_bindings.dart';
import 'package:api_bindings/json.dart';
import 'package:darq/darq.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:okidoki/core/core.dart';
import 'package:okidoki/domain/domain.dart' as domain;
import 'package:okidoki/providers/providers.dart';
import 'package:okidoki/utils/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:signalr_netcore/signalr.dart';

part 'signalr_gateway.g.dart';

class SignalRRetryPolicy implements IRetryPolicy {
  late List<int?> _retryDelays;

  static const List<int?> kDefRetries = [
    0,
    1000,
    2000,
    4000,
    8000,
  ];

  new({List<int>? retryDelays}) {
    _retryDelays = retryDelays != null ? [...retryDelays, null] : kDefRetries;
  }

  @override
  int? nextRetryDelayInMilliseconds(RetryContext retryContext) {
    return _retryDelays.elementAtOrDefault(
      retryContext.previousRetryCount,
      defaultValue: _retryDelays.last,
    );
  }
}

@riverpod
class SignalRClient extends _$SignalRClient {
  @override
  Future<HubConnection> build() async {
    final token = await ref.watch(tokenStorageProvider.future);

    if (token == null) return future;

    final url = ReleaseConfig.signalRUrl;
    final hubProtLogger = Logger("SignalR - hub");
    final transportProtLogger = Logger("SignalR - transport");

    final httpConnectionOptions = HttpConnectionOptions(
      httpClient: WebSupportingHttpClient(
        hubProtLogger,
        httpClientCreateCallback: (x) {},
      ),
      accessTokenFactory: () => Future.value(token.accessToken),
      logger: hubProtLogger,
      requestTimeout: 10000,
      logMessageContent: true,
    );

    final hubConnection = HubConnectionBuilder()
        .withUrl(url, options: httpConnectionOptions)
        .withAutomaticReconnect(reconnectPolicy: SignalRRetryPolicy())
        .configureLogging(transportProtLogger)
        .configureDeserializeCallback(deserializeCallback)
        .build();

    await hubConnection.start();
    return hubConnection;
  }

  T deserializeCallback<T>(dynamic value) {
    debugPrint("Deserializing value: $value to $T");
    return JsonConverter.fromJson(value);
  }

  Future<Object?>? typing(domain.SnowflakeId channelId) => state.value?.invoke(
    "Typing",
    args: [
      channelId,
    ],
  );
}

@riverpod
class SignalrGateway extends _$SignalrGateway {
  @override
  Stream<RealTimeEvent> build() async* {
    final connection = await ref.watch(signalRClientProvider.future);
    final controller = StreamController<RealTimeEvent>();

    ref.onDispose(() async {
      debugPrint("signalr gateway dispose");
      await controller.close();
      await connection.stop();
    });

    if (connection.state != .Connected) {
      await connection.start();
    }

    void messageReceived(ChatMessageDto message) {
      controller.add(MessageReceived(message));
    }

    void messageEdited(ChatMessageDto message) {
      controller.add(MessageEdited(message));
    }

    void messageDeleted(domain.SnowflakeId message) {
      controller.add(MessageDeleted(message));
    }

    void joinGuild(GuildProfileDto guildProfile) {
      ref
          .read(guildsProvider.notifier)
          .add(domain.Guild.profileFromDto(guildProfile));
    }

    void leaveGuild(domain.SnowflakeId guildId) {
      ref.read(guildsProvider.notifier).remove(guildId);
    }

    void addedChannel(GuildChannelDto channelDto) {
      final channel = domain.GuildChannel.fromDto(channelDto);
      if (ref.exists(guildProvider(channel.guildId))) {
        ref.read(guildProvider(channel.guildId).notifier).addChannel(channel);
      }
    }

    void removedChannel(
      domain.SnowflakeId guildId,
      domain.SnowflakeId channelId,
    ) {
      if (ref.exists(guildProvider(guildId))) {
        ref.read(guildProvider(guildId).notifier).removeChannel(channelId);
      }
    }

    void userOnlineStateChanged(
      domain.SnowflakeId userId,
      UserOnlineState userState,
    ) {
      // Implement the logic to handle user online state changes
    }

    // TODO implement friend related callbacks
    void friendRequest(UserProfileDto userProfile) {
      // final guildId = param.guildId!;
    }
    void friendAdded(UserProfileDto userProfile) {
      // final guildId = param.guildId!;
    }
    void friendRemoved(domain.SnowflakeId userId) {
      // final guildId = param.guildId!;
    }

    void updatedGuildProfile(GuildProfileDto param) {
      final guild = domain.Guild.profileFromDto(param);
      ref.read(guildProvider(guild.id).notifier).updateProfile(guild);
    }

    void profileUpdated(UserProfileDto userProfileDto) {
      final user = domain.UserProfile.fromDto(userProfileDto);
      final provider = userProfileProvider(user.id);
      if (ref.exists(provider)) {
        ref.read(provider.notifier).set(user);
      }
    }

    connection.onTyped<UserProfileDto>("FriendRequest", friendRequest);
    connection.onTyped<UserProfileDto>("FriendAdded", friendAdded);
    connection.onTyped<domain.SnowflakeId>("FriendRemoved", friendRemoved);

    connection.onTyped<ChatMessageDto>("AddMessage", messageReceived);
    connection.onTyped<ChatMessageDto>("EditMessage", messageEdited);
    connection.onTyped<domain.SnowflakeId>("DeleteMessage", messageDeleted);

    connection.onTyped<GuildProfileDto>("JoinGuild", joinGuild);
    connection.onTyped<domain.SnowflakeId>("LeaveGuild", leaveGuild);

    connection.onTyped<GuildChannelDto>("AddedChannel", addedChannel);
    connection.onTyped2<domain.SnowflakeId, domain.SnowflakeId>(
      "RemovedChannel",
      removedChannel,
    );

    connection.onTyped<UserProfileDto>("UpdatedProfile", profileUpdated);
    connection.onTyped<GuildProfileDto>(
      "UpdatedGuildProfile",
      updatedGuildProfile,
    );

    connection.onTyped2<domain.SnowflakeId, UserOnlineState>(
      "UserOnlineStateChangedAsync",
      userOnlineStateChanged,
    );

    connection.onTyped3<domain.SnowflakeId, domain.SnowflakeId, DateTime>(
      "Typing",
      (channelId, userId, dateTime) {
        ref
            .read(chatProvider(channelId).notifier)
            .receiveTyping(userId, dateTime);
      },
    );

    yield* controller.stream;
    Future.delayed(
      Duration(milliseconds: 500),
      () => controller.add(GatewayReady()),
    );
  }
}

class RealTimeEvent {
  const RealTimeEvent([this.content]);

  final String? content;
}

class GatewayReady extends RealTimeEvent {}

class MessageReceived extends RealTimeEvent {
  const MessageReceived(this.message);
  final ChatMessageDto message;
}

class MessageEdited extends RealTimeEvent {
  const MessageEdited(this.message);
  final ChatMessageDto message;
}

class MessageDeleted extends RealTimeEvent {
  const MessageDeleted(this.id);
  final domain.SnowflakeId id;
}

class const Typing({
  required final domain.SnowflakeId channelId,
  required final domain.SnowflakeId userId,
  required final DateTime dateTime,
}) extends RealTimeEvent {}
