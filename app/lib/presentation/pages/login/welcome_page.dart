import 'package:auto_route/auto_route.dart';
import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';

@RoutePage()
class const WelcomePage({super.key}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      spacing: 20,
      children: [
        Container(
          height: 4,
          width: 48,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(99),
          ),
        ),
        Text(
          context.s.auth_welcome_title,
          style: context.fonts.title1,
          textAlign: .center,
        ),
        Text(
          context.s.auth_welcome_description,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          textAlign: .center,
        ),
        const SizedBox(height: 4),
        Button.icon(
          onPressed: () => context.navigateTo(LoginRoute()),
          buttonType: ButtonType.primary,
          icon: const Icon(Icons.login_rounded),
          label: Text(context.s.generic_login),
        ),
        Button.icon(
          buttonType: ButtonType.secondary,
          onPressed: () => context.navigateTo(RegisterRoute()),
          icon: const Icon(Icons.person_add_alt_1_rounded),
          label: Text(context.s.generic_register),
        ),
      ],
    );
  }
}

@RoutePage()
class const InvitePage({
  super.key,
  @PathParam() required final String guildInvitationCode,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invite = ref.watch(guildInviteProvider(guildInvitationCode));
    return invite.map(
      data: (data) => buildInvitation(context, data.value),
      error: (error) => buildError(context),
      loading: (loading) => const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget buildInvitation(BuildContext context, GuildInvitation data) {
    final inviterName = data.createdBy.hasNickname
        ? "${data.createdBy.nickname} (${data.createdBy.userName})"
        : data.createdBy.userName;
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      spacing: 20,
      children: [
        Text(
          context.s.auth_invite_title,
          style: context.fonts.title2,
          textAlign: .center,
        ),
        Surface(
          variant: SurfaceThemes.tonal,
          borderRadius: context.values.borderL,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              UserAvatar(
                id: data.createdBy.id,
                image: data.createdBy.profilePicture,
                diameter: 56,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 4,
                  children: [
                    Text(
                      context.s.auth_invite_inviter(inviterName),
                      style: context.fonts.caption1,
                    ),
                    Text(
                      data.guild.name,
                      style: context.fonts.subtitle1,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              UserAvatar(
                id: data.guild.id,
                image: data.guild.image,
                diameter: 40,
              ),
            ],
          ),
        ),
        RegisterPage(
          guildInvitationCode: guildInvitationCode,
        ),
      ],
    );
  }

  Widget buildError(BuildContext context) => Column(
    mainAxisSize: .min,
    spacing: 12,
    children: [
      Icon(
        Icons.link_off_rounded,
        size: 40,
        color: Theme.of(context).colorScheme.error,
      ),
      Text(
        context.s.auth_invite_unavailable,
        style: context.fonts.subtitle2,
        textAlign: .center,
      ),
    ],
  );
}
