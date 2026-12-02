import 'package:hooks_riverpod/experimental/mutation.dart';
import 'package:okidoki/mutations/mutations/guild/guild_mutations.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/utils/utils.dart';

class AddChannelDialog extends HookConsumerWidget {
  const AddChannelDialog({super.key, required this.guildId});

  final SnowflakeId guildId;

  static Future<void> open(BuildContext context, SnowflakeId guildId) {
    return showResponsivePopup(
      context: context,
      showDragHandle: true,
      builder: (context) => AddChannelDialog(guildId: guildId),
      dialogConstraints: BoxConstraints(maxWidth: 560),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channelNameController = useTextEditingController();
    final mutation = GuildMutations.getCreateChannel();

    return Padding(
      padding: EdgeInsets.zero,
      child: BaseDialog(
        title: context.s.guild_create_channel_title,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: .stretch,
          spacing: 20,
          children: [
            Center(
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.tag_rounded,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            Text(
              context.s.guild_create_channel_description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: .center,
            ),
            TextFormField(
              controller: channelNameController,
              autofocus: true,
              decoration: InputDecoration(
                labelText: context.s.guild_channel_name,
                hintText: context.s.guild_channel_name_hint,
                prefixIcon: const Icon(Icons.tag_rounded),
              ),
            ),
            const SizedBox(height: 4),
            Button.icon(
              onPressed: mutation is MutationPending
                  ? null
                  : () => mutation
                        .run(
                          ref,
                          GuildMutations.createChannelCb(
                            guildId: guildId,
                            name: channelNameController.text,
                          ),
                        )
                        .then((x) {
                          if (context.mounted) {
                            Navigator.pop(context);
                          }
                        }),
              buttonType: ButtonType.primary,
              icon: mutation is MutationPending
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.add_rounded),
              label: Text(context.s.guild_add_channel),
            ),
          ],
        ),
      ),
    );
  }
}
