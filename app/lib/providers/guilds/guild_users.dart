import 'package:okidoki/domain/user/user.dart';
import 'package:okidoki/utils/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'guild_users.g.dart';

@riverpod
class GuildUsers extends _$GuildUsers {
  @override
  Future<List<UserProfile>> build(SnowflakeId guildId) async =>
      ref
          .callApi(
            (api, ct) => api.getGuildsApi().getUserList(
              guildId: guildId,
              cancelToken: ct,
            ),
            errorTitle: "Failed to fetch guild users for guild ID $guildId",
          )
          .then((users) => users.map(UserProfile.fromDto).toList());
}
