import 'package:api_bindings/api_bindings.dart';
import 'package:auto_route/auto_route.dart';
import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/mutations/mutations.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';
import 'package:okidoki/utils/utils.dart';

@RoutePage()
class FriendsPage extends HookConsumerWidget {
  const FriendsPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();

    final received = ref.watch(receivedFriendRequestsProvider).requireValue;
    final sent = ref.watch(sentFriendRequestsProvider).requireValue;

    return BaseMainScreen(
      topBar: FriendsTopBar(),
      body: CustomScrollView(
        controller: scrollController,
        slivers:
            [
                  SliverToBoxAdapter(child: TextField()),
                  if (received.isNotEmpty) ...[
                    SliverToBoxAdapter(
                      child: Text(context.s.friends_received(received.length)),
                    ),
                    SliverList.builder(
                      itemCount: received.length,
                      itemBuilder: (context, index) =>
                          ReceivedFriendRequestEntry(request: received[index]),
                    ),
                  ],
                  if (sent.isNotEmpty) ...[
                    SliverToBoxAdapter(
                      child: Text(context.s.friends_sent(sent.length)),
                    ),
                    SliverList.builder(
                      itemCount: sent.length,
                      itemBuilder: (context, index) =>
                          SentFriendRequestEntry(request: sent[index]),
                    ),
                    SliverList.separated(
                      separatorBuilder: (context, index) => Space(space: 4),
                      itemCount: 10,
                      itemBuilder: (context, index) =>
                          SentFriendRequestEntry.skeleton(),
                    ),
                  ],
                ]
                .map(
                  (e) => SliverPadding(
                    padding: context.values.containerPadding,
                    sliver: e,
                  ),
                )
                .toList(),
      ),
    );
  }
}

class FriendsTopBar extends BaseTopBar {
  const FriendsTopBar({super.key});

  @override
  List<Widget>? get actions => [Icon(Icons.phone), Icon(Icons.pin)];

  @override
  Widget build(BuildContext context) => BaseTopBar(
    title: Text(context.s.friends_title),
    actions: actions,
  ).build(context);
}

class ReceivedFriendRequestEntry extends ConsumerWidget {
  const new({
    super.key,
    required ReceivedRequest this.request,
  });

  const new skeleton({super.key}) : request = null;

  final ReceivedRequest? request;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mutation = useMemoized(FriendMutations.getAcceptInvite);
    mutation.showPopupOnError(context, ref);
    return BaseFriendRequestEntry(
      userId: request?.sender.id ?? SnowflakeId.zero,
      profilePicture: request?.sender.profilePicture,
      state: request?.sender.state,
      nickname: request?.sender.nickname ?? TextGen.nick(),
      username: request?.sender.userName ?? TextGen.nick(),
      isSkeleton: request == null,
      hasAcceptButton: true,
      accept: request == null
          ? null
          : () => mutation.run(
              ref,
              FriendMutations.acceptInviteCb(request!.sender.id),
            ),
      decline: request == null ? null : () {},
    );
  }
}

class SentFriendRequestEntry extends StatelessWidget {
  const new({
    super.key,
    required SentRequest this.request,
  });

  const new skeleton({super.key}) : request = null;

  final SentRequest? request;

  @override
  Widget build(BuildContext context) {
    return BaseFriendRequestEntry(
      userId: request?.target.id ?? SnowflakeId.zero,
      profilePicture: request?.target.profilePicture,
      state: request?.target.state,
      nickname: request?.target.nickname ?? TextGen.nick(),
      username: request?.target.userName ?? TextGen.nick(),
      isSkeleton: request == null,
      decline: request == null ? null : () {},
    );
  }
}

class BaseFriendRequestEntry extends StatelessWidget {
  const new({
    super.key,
    required this.userId,
    required this.profilePicture,
    required this.state,
    required this.nickname,
    required this.username,
    this.isSkeleton = false,
    this.accept,
    this.decline,
    this.hasAcceptButton = false,
  });

  final SnowflakeId userId;
  final String? profilePicture;
  final UserOnlineState? state;
  final String nickname;
  final String username;
  final bool isSkeleton;
  final void Function()? accept;
  final void Function()? decline;
  final bool hasAcceptButton;

  @override
  Widget build(BuildContext context) {
    final avatar = UserAvatar(
      id: userId,
      image: profilePicture,
      diameter: 40,
    );

    return Skeletonizer(
      enabled: isSkeleton,
      child: SizedBox(
        height: 56,
        child: InteractiveSurface(
          borderRadius: context.values.border,
          builder: (context, isHighlighted, child) => GlassSurface(
            borderRadius: context.values.border,
            blur: isHighlighted ? 8 : 0,
            opacity: isHighlighted ? 0.16 : 0,
            borderOpacity: isHighlighted ? 0.12 : 0,
            shadowOpacity: isHighlighted ? 0.08 : 0,
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            child: child,
          ),
          child: UserIdentity(
            avatar: state == null || isSkeleton
                ? avatar
                : AvatarStatusBadge(state: state!, child: avatar),
            title: nickname,
            subtitle: username,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: context.values.spacingS,
              children: [
                if (hasAcceptButton)
                  IconButton(
                    onPressed: accept,
                    icon: const Icon(Icons.check),
                  ),
                IconButton(
                  onPressed: decline,
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
