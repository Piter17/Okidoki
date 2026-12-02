import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';
import 'package:auto_route/auto_route.dart';
import 'package:snowflake_id/snowflake_id.dart';

class const GuildList({
  super.key,
}) extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final guilds = ref.watch(guildsProvider);
    final current = AutoRouter.of(context, watch: true).currentChild;
    final selectedGuildIdString = current?.params.optString('guildId');
    final selectedGuildId = selectedGuildIdString == null
        ? null
        : SnowflakeId.fromString(selectedGuildIdString);
    final isFriendsSelected = current?.name == FriendsRoute.name;

    return SizedBox(
      width: 40 + context.values.spacing * 2.5,
      child: SideNavigatorBase(
        top: DMIcon(
          unreadItems: 4,
          isSelected: isFriendsSelected,
          onTap: () => context.router.push(FriendsRoute()),
        ),
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: .symmetric(vertical: 12),
              sliver: SliverList.separated(
                separatorBuilder: (context, index) => Space(space: 12),
                itemCount: guilds.isLoading ? 10 : guilds.requireValue.length,
                itemBuilder: (context, index) => Align(
                  alignment: .centerLeft,
                  child: guilds.isLoading
                      ? GuildIcon.skeleton()
                      : GuildIconContextMenu(
                          guild: guilds.requireValue[index],
                          child: GuildIcon(
                            key: ValueKey(guilds.requireValue[index].id),
                            guildProfile: guilds.requireValue[index],
                            isSelected:
                                guilds.requireValue[index].id ==
                                selectedGuildId,
                            onTap: () {
                              final guild = guilds.requireValue[index];
                              context.router.push(
                                guild.mainChannelId == null
                                    ? GuildRoute(
                                        guildId: guild.id.toString(),
                                      )
                                    : GuildChatRoute(
                                        guildId: guild.id.toString(),
                                        channelId: guild.mainChannelId!
                                            .toString(),
                                      ),
                              );
                            },
                          ),
                        ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: AddGuildIcon(
                onTap: () => AddGuildPage.open(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
