import 'package:api_bindings/api_bindings.dart';
import 'package:hooks_riverpod/experimental/mutation.dart';
import 'package:okidoki/core/core.dart';
import 'package:okidoki/domain/domain.dart' as domain;
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';
import 'package:okidoki/utils/utils.dart';

final createInvitationMutation = Mutation<GuildInvitationDto>();

class GuildInvitePopup extends HookConsumerWidget {
  final SnowflakeId guildId;

  const new({super.key, required this.guildId});

  static Future<void> open(BuildContext context, SnowflakeId guildId) {
    return showResponsivePopup(
      context: context,
      dialogConstraints: const BoxConstraints(maxWidth: 480, maxHeight: 520),
      builder: (context) => GuildInvitePopup(guildId: guildId),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final guild = ref.watch(guildProvider(guildId)).requireValue;
    final invitationState = ref.watch(createInvitationMutation);
    if (invitationState is MutationIdle) {
      Future(
        () => createInvitationMutation.run(ref, (tsx) async {
          return tsx.callApi(
            (f) => f.getGuildsApi().createInvitation(guildId: guildId),
          );
        }),
      );
    }

    final link = switch (invitationState) {
      MutationSuccess<GuildInvitationDto>(:final value) =>
        ReleaseConfig.getInviteUrl(value.code),
      _ => null,
    };

    createInvitationMutation.showPopupOnError(context, ref);

    return GuildInviteView(
      guild: guild,
      invitationUrl: link,
    );
  }
}

class GuildInviteView extends StatelessWidget {
  final domain.Guild guild;
  final String? invitationUrl;

  const GuildInviteView({
    super.key,
    required this.guild,
    required this.invitationUrl,
  });

  @override
  Widget build(BuildContext context) {
    return BaseDialog(
      centerText: false,
      title: context.s.guild_invite_server,
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: 20,
        children: [
          Surface(
            variant: SurfaceThemes.tonal,
            borderRadius: context.values.borderL,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                UserAvatar(
                  id: guild.id,
                  image: guild.image,
                  diameter: 52,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    spacing: 4,
                    children: [
                      Text(
                        context.s.guild_invite_prompt,
                        style: context.fonts.caption1,
                      ),
                      Text(
                        guild.name,
                        style: context.fonts.subtitle1,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _Invitation(
            value: invitationUrl,
          ),
        ],
      ),
    );
  }
}

class _Invitation extends StatelessWidget {
  final String? value;

  const new({
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: context.values.border,
        border: Border.all(
          color: context.appColors.info.outline.withValues(alpha: 0.7),
        ),
        color: context.appColors.info.base.withValues(alpha: 0.12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: value == null
            ? Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  spacing: 12,
                  children: [
                    const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    Text(context.s.guild_invite_creating),
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: .stretch,
                spacing: 12,
                children: [
                  SelectionArea(
                    child: Text(
                      value!,
                      style: context.fonts.bodyStrong,
                    ),
                  ),
                  Button.icon(
                    onPressed: () => ClipboardHelpers.setText(value!),
                    buttonType: ButtonType.primary,
                    icon: const Icon(Icons.copy_rounded),
                    label: Text(context.s.generic_copy),
                  ),
                ],
              ),
      ),
    );
  }
}
