import 'package:api_bindings/api_bindings.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/utils/utils.dart';

part 'guild.freezed.dart';

@freezed
sealed class Guild with _$Guild {
  const factory Guild.asMember({
    required SnowflakeId? ownerId,
    required List<GuildRole>? roles,
    required List<GuildChannel>? channels,
    required String? ownerUserName,
    required int? memberCount,
    required SnowflakeId id,
    required String name,
    required SnowflakeId? mainChannelId,
    required String? image,
  }) = GuildAsMember;
  const factory Guild.profile({
    required SnowflakeId id,
    required String name,
    required SnowflakeId? mainChannelId,
    required String? image,
  }) = GuildProfile;

  static GuildAsMember fromDto(GuildDto dto) {
    return GuildAsMember(
      ownerId: dto.ownerId,
      roles: dto.roles?.map(GuildRole.fromDto).toList(),
      channels: dto.channels?.map(GuildChannel.fromDto).toList(),
      ownerUserName: dto.ownerUserName,
      memberCount: dto.memberCount,
      id: dto.id,
      name: dto.name,
      mainChannelId: dto.mainChannelId,
      image: dto.image,
    );
  }

  static GuildProfile profileFromDto(GuildProfileDto dto) {
    return GuildProfile(
      id: dto.id,
      name: dto.name,
      mainChannelId: dto.mainChannelId,
      image: dto.image,
    );
  }
}

class const GuildRole({
  required final SnowflakeId id,
  required final SnowflakeId guildId,
  required final String name,
  required final FlagsHelper<GuildPermissions>? permissions,
  required final int? color,
}) {
  factory GuildRole.fromDto(GuildRoleDto dto) {
    return GuildRole(
      id: dto.id,
      guildId: dto.guildId,
      name: dto.name,
      permissions: dto.permissions != null
          ? FlagsHelper<GuildPermissions>(dto.permissions!.toInt())
          : null,
      color: dto.color?.toInt(),
    );
  }
}

class const GuildChannel({
  required final SnowflakeId id,
  required final SnowflakeId guildId,
  required final SnowflakeId? channelGroupId,
  required final String name,
  required final ChannelType? type,
  required final int? orderNumber,
}) {
  factory GuildChannel.fromDto(GuildChannelDto dto) {
    return GuildChannel(
      id: dto.id,
      guildId: dto.guildId,
      channelGroupId: dto.channelGroupId,
      name: dto.name,
      type: dto.type,
      orderNumber: dto.orderNumber?.toInt(),
    );
  }
}

class const GuildInvitation({
  required final SnowflakeId id,
  required final String code,
  required final Guild guild,
  required final UserProfile createdBy,
}) {
  factory GuildInvitation.fromDto(GuildInvitationDto dto) {
    return GuildInvitation(
      id: dto.id,
      guild: Guild.profileFromDto(dto.guild),
      code: dto.code,
      createdBy: UserProfile.fromDto(dto.createdBy),
    );
  }
}
